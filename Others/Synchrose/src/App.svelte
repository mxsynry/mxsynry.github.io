<script lang="ts">
  import { onMount, tick } from "svelte";
  import Versions from "./components/Versions.svelte";
  import ComparePanel from "./components/ComparePanel.svelte";
  import CatalogTable from "./components/CatalogTable.svelte";
  import EvidenceDrawer from "./components/EvidenceDrawer.svelte";
  import FilterPanel from "./components/FilterPanel.svelte";
  import SourceStrip from "./components/SourceStrip.svelte";
  import TermsGuide from "./components/TermsGuide.svelte";
  import SourceGuide from "./components/SourceGuide.svelte";
  import {
    filterCatalog,
    initialUpdate,
    readSnapshot,
    refreshCatalog,
  } from "./lib/catalog";
  import { resolveApiBase } from "./lib/config";
  import type { CatalogFilters } from "./lib/catalog/model";
  import { formatTime } from "./lib/format";

  function defaultFilters(): CatalogFilters {
    return {
      search: "",
      platform: "all",
      working: "all",
      detection: "all",
      price: "all",
      source: "all",
      feature: "all",
      type: "all",
      key: "all",
      sunc: "all",
      sort: "status",
    };
  }

  const apiBase = resolveApiBase();
  let catalog = $state(initialUpdate(readSnapshot()));
  let filters = $state<CatalogFilters>(defaultFilters());
  let view = $state<"table" | "grid">("table");
  let comparison = $state<string[]>([]);
  let selectedId = $state<string | null>(null);
  let helpRecordId = $state<string | null>(null);
  let showVersions = $state(false);
  let filtered = $derived(filterCatalog(catalog.records, filters));
  let selected = $derived(
    catalog.records.find((record) => record.id === selectedId) ?? null,
  );
  let helpRecord = $derived(
    catalog.records.find((record) => record.id === helpRecordId) ?? null,
  );
  let latestFetch = $derived(
    Object.values(catalog.health)
      .map((item) => item.fetchedAt)
      .filter(Boolean)
      .sort()
      .at(-1) ?? null,
  );

  async function refresh() {
    catalog = await refreshCatalog(apiBase, catalog, (update) => {
      catalog = update;
    });
  }

  function resetFilters() {
    filters = defaultFilters();
  }

  function focusSearch() {
    const input = document.querySelector<HTMLInputElement>(
      ".search-control input",
    );
    input?.focus({ preventScroll: true });
    input?.scrollIntoView({ block: "center", behavior: "instant" });
  }

  function toggleCompare(id: string) {
    if (comparison.includes(id))
      comparison = comparison.filter((item) => item !== id);
    else if (comparison.length < 4) comparison = [...comparison, id];
  }

  function showMobile() {
    filters = {
      ...defaultFilters(),
      platforms: ["android", "ios"],
      type: "Internal",
    };
    document.getElementById("catalog")?.scrollIntoView({ block: "start" });
  }

  async function showTerms(id: string) {
    helpRecordId = id;
    await tick();
    const guide = document.getElementById("terms");
    guide?.focus({ preventScroll: true });
    guide?.scrollIntoView({ block: "start" });
  }

  onMount(() => {
    void refresh();
    const onKeydown = (event: KeyboardEvent) => {
      if (
        event.key.toLowerCase() === "k" &&
        (event.metaKey || event.ctrlKey) &&
        !document.querySelector("dialog[open]")
      ) {
        event.preventDefault();
        focusSearch();
      }
    };
    window.addEventListener("keydown", onKeydown);
    return () => window.removeEventListener("keydown", onKeydown);
  });
</script>

<svelte:head><meta name="color-scheme" content="dark" /></svelte:head>

<a class="skip-link" href="#catalog">Skip to catalog</a>
<header class="site-header">
  <div class="header-inner">
    <a class="brand" href="./" aria-label="Synchrose home">
      <svg viewBox="0 0 36 36" aria-hidden="true">
        <path d="M7 9h17l5 5v13H12l-5-5V9Z"></path>
        <path d="M12 15h12M12 21h8"></path>
      </svg>
      <strong>Synchrose</strong>
    </a>
    <nav class="section-nav" aria-label="On this page">
      <a class="nav-current" href="#catalog">Catalog</a>
      <a
        href="#versions"
        onclick={() => {
          showVersions = true;
        }}
      >
        Versions
      </a>
      <a href="#terms">Terms &amp; tests</a>
      <a href="#source-guide">Sources</a>
    </nav>
    <button
      class="refresh-button"
      class:spinning={catalog.pending > 0}
      type="button"
      aria-label={catalog.pending > 0
        ? "Refreshing catalog"
        : "Refresh catalog"}
      aria-busy={catalog.pending > 0}
      onclick={refresh}
      disabled={catalog.pending > 0}
    >
      <svg viewBox="0 0 20 20" aria-hidden="true">
        <path d="M16.2 7.3A6.5 6.5 0 1 0 16 13"></path>
        <path d="M16 3v4.5h-4.5"></path>
      </svg>
      <span class="refresh-label">
        {catalog.pending > 0 ? "Refreshing" : "Refresh"}
      </span>
    </button>
  </div>
</header>

<main>
  <section
    class="catalog-section"
    id="catalog"
    aria-labelledby="catalog-title"
    tabindex="-1"
  >
    <header class="catalog-heading">
      <div>
        <h1 id="catalog-title">Roblox executor reports</h1>
        <p>Reported status, compatibility and pricing.</p>
      </div>
      <p class="last-fetch">
        Last fetched <time>{formatTime(latestFetch)}</time>
      </p>
    </header>

    <SourceStrip health={catalog.health} />

    <div class="workspace" id="catalog-workspace">
      <FilterPanel
        {filters}
        onfilterschange={(next) => {
          filters = next;
        }}
        onreset={resetFilters}
      />

      <div class="catalog-toolbar">
        <p
          class="result-count"
          role="status"
          aria-live="polite"
          aria-atomic="true"
        >
          <strong>{filtered.length}</strong>
          {filtered.length === 1 ? "report" : "reports"}
          {#if filtered.length !== catalog.records.length}<span>
              of {catalog.records.length}
            </span>{/if}
        </p>
        <div class="catalog-actions">
          <label class="sort-control">
            <span>Sort</span>
            <select
              value={filters.sort}
              onchange={(event) => {
                filters = {
                  ...filters,
                  sort: event.currentTarget.value as CatalogFilters["sort"],
                };
              }}
            >
              <option value="status">Status</option>
              <option value="sources">Source coverage</option>
              <option value="sunc">sUNC</option>
              <option value="name">Name</option>
              <option value="popular">Popularity</option>
              <option value="random">Random</option>
              <option value="price">Price</option>
              <option value="value">Value</option>
            </select>
          </label>
          <div class="view-controls" role="group" aria-label="Catalog view">
            <button
              type="button"
              aria-pressed={view === "table"}
              onclick={() => {
                view = "table";
              }}
            >
              <svg viewBox="0 0 20 20" aria-hidden="true">
                <path d="M7 5h10M7 10h10M7 15h10M3 5h.01M3 10h.01M3 15h.01"
                ></path>
              </svg>
              List
            </button>
            <button
              type="button"
              aria-pressed={view === "grid"}
              onclick={() => {
                view = "grid";
              }}
            >
              <svg viewBox="0 0 20 20" aria-hidden="true">
                <rect x="3" y="3" width="5" height="5" rx="1"></rect><rect
                  x="12"
                  y="3"
                  width="5"
                  height="5"
                  rx="1"
                ></rect><rect x="3" y="12" width="5" height="5" rx="1"
                ></rect><rect x="12" y="12" width="5" height="5" rx="1"></rect>
              </svg>
              Grid
            </button>
          </div>
          <ComparePanel
            records={catalog.records}
            selected={comparison}
            onchange={(ids) => {
              comparison = ids;
            }}
            onopen={(id) => {
              selectedId = id;
            }}
          />
        </div>
      </div>

      <CatalogTable
        {view}
        records={filtered}
        loading={catalog.pending > 0 && catalog.records.length === 0}
        selected={comparison}
        oncompare={toggleCompare}
        onreset={resetFilters}
        onopen={(id) => {
          selectedId = id;
        }}
      />
      <p class="catalog-note">
        Status is source-reported. Open a report for dates and conflicting
        claims.
      </p>
    </div>
  </section>

  <section class="reference-section" aria-label="Reference">
    <Versions bind:expanded={showVersions} onmobile={showMobile} />
    {#if helpRecord}
      <button
        class="return-to-record"
        type="button"
        onclick={() => {
          selectedId = helpRecordId;
          helpRecordId = null;
        }}
      >
        Back to {helpRecord.name} report
      </button>
    {/if}
    <TermsGuide />
    <SourceGuide />
  </section>
</main>

<footer class="site-footer">
  <a class="footer-brand" href="#catalog">Synchrose</a>
  <p>Public reports, with their sources.</p>
  <a href="#catalog">Back to catalog</a>
</footer>

{#if selected}
  <EvidenceDrawer
    {apiBase}
    record={selected}
    onshowterms={() => {
      void showTerms(selected.id);
    }}
    ondismiss={() => {
      selectedId = null;
    }}
  />
{/if}
