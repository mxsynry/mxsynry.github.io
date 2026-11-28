<script lang="ts">
  import {
    SOURCE_IDS,
    SOURCE_META,
    type SourceHealth,
    type SourceId,
  } from "../lib/catalog/model";
  import { formatTime } from "../lib/format";
  let { health }: { health: Record<SourceId, SourceHealth> } = $props();
  let summary = $derived(
    [
      ["live", "live"],
      ["cached", "cached"],
      ["error", "unavailable"],
      ["loading", "connecting"],
    ]
      .map(([state, label]) => {
        const count = SOURCE_IDS.filter(
          (source) => health[source].state === state,
        ).length;
        return count ? count + " " + label : "";
      })
      .filter(Boolean)
      .join(" · "),
  );
  function stateLabel(source: SourceId): string {
    return {
      live: "Live",
      cached: "Cached",
      error: "Unavailable",
      loading: "Connecting",
    }[health[source].state];
  }
</script>

<details class="source-health">
  <summary>
    <span class="source-health-label">Data sources</span>
    <span class="health-summary" aria-live="polite" aria-atomic="true">
      {summary}
    </span>
    <svg viewBox="0 0 20 20" aria-hidden="true">
      <path d="m6 8 4 4 4-4"></path>
    </svg>
  </summary>
  <section class="source-strip" aria-label="Data source health">
    {#each SOURCE_IDS as source}
      <article class="source-cell" data-state={health[source].state}>
        <header>
          <a
            class="source-name"
            href={SOURCE_META[source].url}
            target="_blank"
            rel="noreferrer"
          >
            {SOURCE_META[source].label}
            <svg viewBox="0 0 16 16" aria-hidden="true">
              <path d="M6 3H3v10h10v-3M8 3h5v5M7 9l6-6"></path>
            </svg>
          </a>
          <span class="source-state">
            <i class="source-indicator" data-state={health[source].state}
            ></i>{stateLabel(source)}
          </span>
        </header>
        <p>{health[source].count} reports</p>
        <small>
          {health[source].state === "cached" ? "Saved" : "Fetched"}
          <time>{formatTime(health[source].fetchedAt)}</time>
        </small>
        {#if health[source].state === "error"}<small>
            Could not connect. Refresh to try again.
          </small>{/if}
      </article>
    {/each}
  </section>
</details>
