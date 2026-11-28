<script lang="ts">
  import { SOURCE_META, type ExecutorRecord } from "../lib/catalog/model";
  import { DETECTION_LABELS, formatSunc, PLATFORM_LABELS } from "../lib/format";
  import Stars from "./Stars.svelte";
  import StatusBadge from "./StatusBadge.svelte";
  interface Props {
    view: "table" | "grid";
    records: ExecutorRecord[];
    loading: boolean;
    selected: string[];
    oncompare: (id: string) => void;
    onopen: (id: string) => void;
    onreset: () => void;
  }
  let { view, records, loading, selected, oncompare, onopen, onreset }: Props =
    $props();
</script>

{#if !records.length && loading}
  <div class="catalog-skeleton" aria-label="Loading reports" aria-busy="true">
    {#each Array(6) as _}<span></span>{/each}
  </div>
{:else if !records.length}
  <section class="catalog-empty">
    <svg viewBox="0 0 32 32" aria-hidden="true">
      <circle cx="14" cy="14" r="9"></circle><path d="m21 21 6 6"></path>
    </svg>
    <h2>No matching reports</h2>
    <p>Try another search or clear your filters.</p>
    <button class="button" type="button" onclick={onreset}>
      Clear filters
    </button>
  </section>
{:else}
  <div class="desktop-catalog" class:hide-table={view === "grid"}>
    <table class="catalog-table">
      <caption class="sr-only">
        Executor reports with source-attributed status. Select reports to
        compare.
      </caption>
      <thead>
        <tr>
          <th class="compare-column"><span class="sr-only">Compare</span></th>
          <th scope="col">Executor</th>
          <th scope="col">Platform</th>
          <th scope="col">Status</th>
          <th scope="col">Detection</th>
          <th scope="col" class="numeric">
            <abbr title="Source-reported sUNC; open the report for provenance">
              sUNC
            </abbr>
          </th>
          <th scope="col">Price</th>
          <th scope="col">Sources</th>
        </tr>
      </thead>
      <tbody>
        {#each records as record (record.id)}
          <tr class:is-selected={selected.includes(record.id)}>
            <td class="compare-column">
              <label class="compare-check">
                <input
                  type="checkbox"
                  aria-label={"Compare " + record.name}
                  checked={selected.includes(record.id)}
                  disabled={selected.length >= 4 &&
                    !selected.includes(record.id)}
                  onchange={() => oncompare(record.id)}
                />
              </label>
            </td>
            <td>
              <button
                class="executor-name"
                type="button"
                onclick={() => onopen(record.id)}
                aria-label={"View " + record.name + " report"}
              >
                <strong>{record.name}</strong>
                <span>{record.type || "Unclassified"}</span>
              </button>
              <Stars
                rating={record.observations.find(
                  (o) => o.source === "pulsery" && (o.reviewCount ?? 0) > 0,
                )?.rating ?? null}
              />
            </td>
            <td class="platform-value">
              {record.platforms
                .map((platform) => PLATFORM_LABELS[platform])
                .join(", ")}
            </td>
            <td><StatusBadge status={record.working} /></td>
            <td
              class="detection-value"
              class:mixed-value={record.detection === "mixed"}
            >
              {DETECTION_LABELS[record.detection]}
            </td>
            <td class="numeric">{formatSunc(record.sunc)}</td>
            <td class="price-value">{record.price || "Not reported"}</td>
            <td>
              <div
                class="source-tokens"
                aria-label={"Sources: " +
                  record.sources
                    .map((source) => SOURCE_META[source].label)
                    .join(", ")}
              >
                {#each record.sources as source}<span>
                    {SOURCE_META[source].label}
                  </span>{/each}
              </div>
              {#if record.conflicts.length}<span class="record-conflict">
                  Mixed reports
                </span>{/if}
            </td>
          </tr>
        {/each}
      </tbody>
    </table>
  </div>

  <div
    class="mobile-catalog"
    class:show-grid={view === "grid"}
    class:compact-list={view === "table"}
  >
    {#each records as record (record.id)}
      <article
        class="record-card"
        class:is-selected={selected.includes(record.id)}
      >
        <header class="mobile-record-head">
          <button
            class="executor-name"
            type="button"
            onclick={() => onopen(record.id)}
            aria-label={"View " + record.name + " report"}
          >
            <strong>{record.name}</strong>
            <span>
              {record.platforms
                .map((platform) => PLATFORM_LABELS[platform])
                .join(" · ")}
            </span>
          </button>
          <StatusBadge status={record.working} />
        </header>
        <Stars
          rating={record.observations.find(
            (o) => o.source === "pulsery" && (o.reviewCount ?? 0) > 0,
          )?.rating ?? null}
        />
        <p class="compact-metrics">
          <span>{record.price || "Price not reported"}</span>
          <span>sUNC {formatSunc(record.sunc)}</span>
        </p>
        <dl class="mobile-metrics">
          <div>
            <dt>Detection</dt>
            <dd>{DETECTION_LABELS[record.detection]}</dd>
          </div>
          <div>
            <dt>sUNC</dt>
            <dd>{formatSunc(record.sunc)}</dd>
          </div>
          <div>
            <dt>Price</dt>
            <dd>{record.price || "Not reported"}</dd>
          </div>
        </dl>
        <footer class="record-card-footer">
          <div class="card-sources">
            <span>
              {record.sources
                .map((source) => SOURCE_META[source].label)
                .join(" · ")}
            </span>
            {#if record.conflicts.length}<span class="record-conflict">
                Mixed reports
              </span>{/if}
          </div>
          <label class="compare-check">
            <input
              type="checkbox"
              aria-label={"Compare " + record.name}
              checked={selected.includes(record.id)}
              disabled={selected.length >= 4 && !selected.includes(record.id)}
              onchange={() => oncompare(record.id)}
            />
            Compare
          </label>
        </footer>
      </article>
    {/each}
  </div>
{/if}
