<script lang="ts">
  import type { ExecutorRecord } from "../lib/catalog/model";
  import {
    STATUS_LABELS,
    DETECTION_LABELS,
    formatSunc,
    PLATFORM_LABELS,
  } from "../lib/format";
  let {
    records,
    selected,
    onchange,
    onopen,
  }: {
    records: ExecutorRecord[];
    selected: string[];
    onchange: (ids: string[]) => void;
    onopen: (id: string) => void;
  } = $props();
  let dialog: HTMLDialogElement;
  let closeButton: HTMLButtonElement;
  let compared = $derived(
    selected
      .map((id) => records.find((record) => record.id === id))
      .filter((record): record is ExecutorRecord => Boolean(record)),
  );
  const fields: { label: string; value: (record: ExecutorRecord) => string }[] =
    [
      { label: "Status", value: (record) => STATUS_LABELS[record.working] },
      {
        label: "Detection",
        value: (record) => DETECTION_LABELS[record.detection],
      },
      {
        label: "Platforms",
        value: (record) =>
          record.platforms
            .map((platform) => PLATFORM_LABELS[platform])
            .join(", "),
      },
      { label: "sUNC", value: (record) => formatSunc(record.sunc) },
      { label: "Price", value: (record) => record.price || "Not reported" },
      { label: "Version", value: (record) => record.version || "Not reported" },
      { label: "Sources", value: (record) => record.sources.join(", ") },
      {
        label: "Features",
        value: (record) => record.features.join(", ") || "Not reported",
      },
    ];
  function open() {
    dialog.showModal();
    closeButton.focus();
  }
</script>

<button class="compare-trigger" type="button" onclick={open}>
  <svg viewBox="0 0 20 20" aria-hidden="true">
    <rect x="2.5" y="4" width="6" height="12" rx="1.5"></rect><rect
      x="11.5"
      y="4"
      width="6"
      height="12"
      rx="1.5"
    ></rect>
  </svg>
  Compare{#if selected.length}<span class="selection-count">
      {selected.length}
    </span>{/if}
</button>

<dialog
  class="comparison-dialog"
  bind:this={dialog}
  aria-labelledby="comparison-title"
>
  <header class="comparison-heading">
    <div>
      <h2 id="comparison-title">Compare reports</h2>
      <p>Select up to four reports.</p>
    </div>
    <button
      class="modal-close"
      type="button"
      bind:this={closeButton}
      onclick={() => dialog.close()}
      aria-label="Close comparison"
    >
      <svg viewBox="0 0 20 20" aria-hidden="true">
        <path d="m5 5 10 10M15 5 5 15"></path>
      </svg>
    </button>
  </header>
  <div class="comparison-controls">
    <label>
      Add report
      <select
        disabled={selected.length >= 4}
        value=""
        onchange={(event) => {
          if (event.currentTarget.value)
            onchange([...selected, event.currentTarget.value]);
          event.currentTarget.value = "";
        }}
      >
        <option value="">Choose a report</option>
        {#each records.filter((record) => !selected.includes(record.id)) as record}<option
            value={record.id}
          >
            {record.name}
          </option>{/each}
      </select>
    </label>
    <p role="status">{selected.length} of 4 selected</p>
    {#if selected.length}<button
        class="text-button"
        type="button"
        onclick={() => onchange([])}
      >
        Clear all
      </button>{/if}
  </div>
  {#if compared.length}
    <p class="comparison-note">
      Source reports may disagree. Open a report for its evidence.
    </p>
    <div class="comparison-scroll">
      <table class="comparison-table">
        <thead>
          <tr>
            <th scope="col">Field</th>{#each compared as record}<th scope="col">
                <div class="comparison-record">
                  <button
                    class="text-button"
                    type="button"
                    onclick={() => onopen(record.id)}
                  >
                    {record.name}
                  </button>
                  <button
                    class="remove-comparison"
                    type="button"
                    aria-label={"Remove " + record.name}
                    onclick={() =>
                      onchange(selected.filter((id) => id !== record.id))}
                  >
                    <svg viewBox="0 0 20 20" aria-hidden="true">
                      <path d="m6 6 8 8M14 6l-8 8"></path>
                    </svg>
                  </button>
                </div>
                {#if record.conflicts.length}<span class="record-conflict">
                    Mixed reports
                  </span>{/if}
              </th>{/each}
          </tr>
        </thead>
        <tbody>
          {#each fields as field}<tr>
              <th scope="row">{field.label}</th>{#each compared as record}<td>
                  {field.value(record)}
                </td>{/each}
            </tr>{/each}
        </tbody>
      </table>
    </div>
    <div class="comparison-mobile">
      <div class="compared-records">
        {#each compared as record}<div>
            <button
              class="text-button"
              type="button"
              onclick={() => onopen(record.id)}
            >
              View {record.name}
            </button>
            <button
              class="remove-comparison"
              type="button"
              aria-label={"Remove " + record.name}
              onclick={() =>
                onchange(selected.filter((id) => id !== record.id))}
            >
              <svg viewBox="0 0 20 20" aria-hidden="true">
                <path d="m6 6 8 8M14 6l-8 8"></path>
              </svg>
            </button>
          </div>{/each}
      </div>
      <dl>
        {#each fields as field}<div class="comparison-field">
            <dt>{field.label}</dt>
            <dd>
              {#each compared as record}<div>
                  <strong>{record.name}</strong><span>
                    {field.value(record)}
                  </span>
                </div>{/each}
            </dd>
          </div>{/each}
      </dl>
    </div>
  {:else}
    <div class="comparison-empty">
      <h3>No reports selected</h3>
      <p>
        Choose a report above, or select Compare beside an executor in the
        catalog.
      </p>
    </div>
  {/if}
</dialog>
