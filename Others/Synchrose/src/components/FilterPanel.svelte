<script lang="ts">
  import type { CatalogFilters, Platform } from "../lib/catalog/model";
  import { FEATURE_OPTIONS } from "../lib/catalog/features";
  type SelectKey =
    | "working"
    | "source"
    | "detection"
    | "price"
    | "valueRating"
    | "type"
    | "key"
    | "sunc";
  interface SelectFilter {
    key: SelectKey;
    label: string;
    options: [string, string][];
  }
  let {
    filters,
    onfilterschange,
    onreset,
  }: {
    filters: CatalogFilters;
    onfilterschange: (filters: CatalogFilters) => void;
    onreset: () => void;
  } = $props();

  let advancedPanel: HTMLDetailsElement;
  const platforms: { value: Platform; label: string }[] = [
    { value: "windows", label: "Windows" },
    { value: "mac", label: "macOS" },
    { value: "android", label: "Android" },
    { value: "ios", label: "iOS" },
  ];
  const primary: SelectFilter[] = [
    {
      key: "working",
      label: "Status",
      options: [
        ["all", "All statuses"],
        ["working", "Working"],
        ["mixed", "Mixed reports"],
        ["broken", "Outdated"],
        ["unknown", "Unknown"],
      ],
    },
    {
      key: "source",
      label: "Source",
      options: [
        ["all", "All sources"],
        ["multi", "2+ sources"],
        ["weao", "WEAO"],
        ["voxlis", "Voxlis"],
        ["pulsery", "Pulsery"],
        ["bypass", "bypass.tools"],
      ],
    },
  ];
  const advanced: SelectFilter[] = [
    {
      key: "price",
      label: "Price",
      options: [
        ["all", "Free and paid"],
        ["free", "Free"],
        ["paid", "Paid"],
      ],
    },
    {
      key: "detection",
      label: "Detection",
      options: [
        ["all", "All detection reports"],
        ["undetected", "Undetected"],
        ["client-mod-only", "Client-mod bypass"],
        ["detected", "Detected"],
        ["mixed", "Mixed reports"],
        ["unknown", "Unknown"],
      ],
    },
    {
      key: "type",
      label: "Type",
      options: [
        ["all", "All types"],
        ...[
          "Internal",
          "External",
          "Aimbot",
          "Server-side",
          "Kernel",
          "Unknown",
        ].map((value): [string, string] => [value, value]),
      ],
    },
    {
      key: "key",
      label: "Key system",
      options: [
        ["all", "Any key setup"],
        ["keyless", "Keyless"],
        ["keysystem", "Key system"],
      ],
    },
    {
      key: "sunc",
      label: "sUNC",
      options: [
        ["all", "Any sUNC report"],
        ["100", "100%"],
        ["80", "80%+"],
        ["50", "50%+"],
        ["measured", "Score reported"],
        ["unknown", "Not reported"],
      ],
    },
    {
      key: "valueRating",
      label: "Price value",
      options: [
        ["all", "Any value"],
        ["good", "Good"],
        ["fair", "Fair"],
        ["expensive", "Expensive"],
        ["unknown", "Unknown"],
      ],
    },
  ];
  const flags = [
    { key: "verified" as const, label: "Source’s Verified badge" },
    { key: "trending" as const, label: "Trending" },
    { key: "warning" as const, label: "Warning reported" },
  ];

  function update<K extends keyof CatalogFilters>(
    key: K,
    value: CatalogFilters[K],
  ) {
    onfilterschange({ ...filters, [key]: value });
  }
  function select(key: SelectKey, value: string) {
    onfilterschange({ ...filters, [key]: value });
  }
  function togglePlatform(platform: Platform) {
    const selected = filters.platforms || [];
    update(
      "platforms",
      selected.includes(platform)
        ? selected.filter((value) => value !== platform)
        : [...selected, platform],
    );
  }
  function toggleFeature(feature: string) {
    const selected = filters.tags || [];
    update(
      "tags",
      selected.includes(feature)
        ? selected.filter((value) => value !== feature)
        : [...selected, feature],
    );
  }

  let active = $derived.by(() => {
    const chips: { id: string; label: string; clear: () => void }[] = [];
    if (filters.search)
      chips.push({
        id: "search",
        label: "Search: " + filters.search,
        clear: () => update("search", ""),
      });
    for (const field of [...primary, ...advanced]) {
      const value = filters[field.key];
      if (value && value !== "all")
        chips.push({
          id: field.key,
          label:
            field.label +
            ": " +
            (field.options.find(([key]) => key === value)?.[1] || value),
          clear: () => select(field.key, "all"),
        });
    }
    for (const platform of filters.platforms || [])
      chips.push({
        id: platform,
        label:
          platforms.find((item) => item.value === platform)?.label || platform,
        clear: () =>
          update(
            "platforms",
            filters.platforms?.filter((value) => value !== platform),
          ),
      });
    for (const feature of filters.tags || [])
      chips.push({
        id: feature,
        label: feature,
        clear: () =>
          update(
            "tags",
            filters.tags?.filter((value) => value !== feature),
          ),
      });
    for (const flag of flags)
      if (filters[flag.key])
        chips.push({
          id: flag.key,
          label: flag.label,
          clear: () => update(flag.key, false),
        });
    if (filters.showInsecure === false)
      chips.push({
        id: "insecure",
        label: "Insecure hidden",
        clear: () => update("showInsecure", true),
      });
    if (filters.showInviteOnly === false)
      chips.push({
        id: "invite",
        label: "Invite-only hidden",
        clear: () => update("showInviteOnly", true),
      });
    return chips;
  });
  let advancedCount = $derived(
    active.filter(
      (chip) =>
        ![
          "search",
          "working",
          "source",
          ...platforms.map((item) => item.value),
        ].includes(chip.id),
    ).length,
  );
</script>

<svelte:window
  onpointerdown={(event) => {
    if (
      advancedPanel?.open &&
      event.target instanceof Node &&
      !advancedPanel.contains(event.target)
    )
      advancedPanel.open = false;
  }}
  onkeydown={(event) => {
    if (
      event.key === "Escape" &&
      advancedPanel?.open &&
      !document.querySelector("dialog[open]")
    ) {
      advancedPanel.open = false;
      advancedPanel.querySelector("summary")?.focus();
      event.preventDefault();
    }
  }}
/>
<section class="filter-panel" aria-label="Catalog controls">
  <div class="primary-controls">
    <label class="search-control">
      <span class="sr-only">Search reports</span>
      <svg viewBox="0 0 24 24" aria-hidden="true">
        <circle cx="10.8" cy="10.8" r="6.7"></circle><path d="m16 16 4.2 4.2"
        ></path>
      </svg>
      <input
        type="search"
        value={filters.search}
        oninput={(event) => update("search", event.currentTarget.value)}
        placeholder="Search executors, platforms or features"
        autocomplete="off"
        aria-keyshortcuts="Control+k Meta+k"
      />
      <kbd>Ctrl K</kbd>
    </label>
    <div class="filter-fields">
      {#each primary as field}<label class="select-control">
          <span>{field.label}</span>
          <select
            value={filters[field.key] || "all"}
            onchange={(event) => select(field.key, event.currentTarget.value)}
          >
            {#each field.options as [value, label]}<option {value}>
                {label}
              </option>{/each}
          </select>
        </label>{/each}
    </div>
  </div>
  <div class="filter-options">
    <fieldset class="platform-filters">
      <legend class="sr-only">Platforms, match any selected</legend>
      <span aria-hidden="true">Platform</span>
      {#each platforms as platform}<label
          class="platform-chip"
          class:is-active={filters.platforms?.includes(platform.value)}
        >
          <input
            type="checkbox"
            checked={filters.platforms?.includes(platform.value)}
            onchange={() => togglePlatform(platform.value)}
          />
          {platform.label}
        </label>{/each}
    </fieldset>
    <details class="advanced-filters" bind:this={advancedPanel}>
      <summary>
        <svg viewBox="0 0 20 20" aria-hidden="true">
          <path d="M3 5h14M3 10h14M3 15h14"></path><circle cx="7" cy="5" r="2"
          ></circle><circle cx="13" cy="10" r="2"></circle><circle
            cx="8"
            cy="15"
            r="2"
          ></circle>
        </svg>
        <span class="filter-button-label">
          <span class="filter-more">More{" "}</span>filters
        </span>{#if advancedCount}<span class="selection-count">
            {advancedCount}
          </span>{/if}
      </summary>
      <div class="advanced-grid">
        {#each advanced as field}<label>
            <span>{field.label}</span>
            <select
              value={filters[field.key] || "all"}
              onchange={(event) => select(field.key, event.currentTarget.value)}
            >
              {#each field.options as [value, label]}<option {value}>
                  {label}
                </option>{/each}
            </select>
            {#if field.key === "valueRating"}<small>
                Source price heuristic; currencies are not converted.
              </small>{/if}
          </label>{/each}
        <fieldset class="filter-checks">
          <legend>Features, match all selected</legend>
          {#each FEATURE_OPTIONS.filter((feature) => !["Key system", "Keyless"].includes(feature)) as feature}<label>
              <input
                type="checkbox"
                checked={filters.tags?.includes(feature)}
                onchange={() => toggleFeature(feature)}
              />{feature}
            </label>{/each}
        </fieldset>
        <fieldset class="filter-checks">
          <legend>Source badges</legend>
          {#each flags as flag}<label>
              <input
                type="checkbox"
                checked={Boolean(filters[flag.key])}
                onchange={(event) =>
                  update(flag.key, event.currentTarget.checked)}
              />{flag.label}
            </label>{/each}
        </fieldset>
        <fieldset class="filter-checks">
          <legend>Visibility</legend>
          <label>
            <input
              type="checkbox"
              checked={filters.showInsecure !== false}
              onchange={(event) =>
                update("showInsecure", event.currentTarget.checked)}
            />Include insecure
          </label>
          <label>
            <input
              type="checkbox"
              checked={filters.showInviteOnly !== false}
              onchange={(event) =>
                update("showInviteOnly", event.currentTarget.checked)}
            />Include invite-only
          </label>
        </fieldset>
      </div>
    </details>
  </div>
  {#if active.length}
    <div class="active-filters" aria-label="Active filters">
      {#each active as chip (chip.id)}<button
          type="button"
          onclick={chip.clear}
          aria-label={"Remove " + chip.label}
        >
          <span>{chip.label}</span><svg viewBox="0 0 16 16" aria-hidden="true">
            <path d="m5 5 6 6M11 5l-6 6"></path>
          </svg>
        </button>{/each}
      <button class="reset-button" type="button" onclick={onreset}>
        Clear all
      </button>
    </div>
  {/if}
</section>
