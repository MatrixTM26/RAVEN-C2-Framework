<script>
  import CodeBlock from "../ui/code-block.svelte";

  export let DatabaseData = {};
  export let IsActive = false;
  export let IsVisible = false;
</script>

<section id="Database" class="DocSection" class:SectionActive={IsActive} class:SectionVisible={IsVisible}>
    <div class="SectionHeader">
        <h2 class="SectionTitle SectionTitleLine">
            <i class="fa-solid fa-database FaIconClean"></i>
            <span>{DatabaseData.Title}</span>
        </h2>
        <p class="SectionDescription">{DatabaseData.Description}</p>
    </div>

    <div class="SnippetWrap">
        <CodeBlock CommandText={DatabaseData.ConfigSnippet} LanguageLabel="properties" />
    </div>

    <div class="TableWrap">
        <table class="DataTable">
            <thead>
                <tr>
                    <th>Backend</th>
                    <th>db.type</th>
                    <th>Notes</th>
                </tr>
            </thead>
            <tbody>
                {#each DatabaseData.Backends as BackendItem}
                <tr>
                    <td class="BackendCell">
                        <i class={`${BackendItem.Icon} FaIconClean`}></i>
                        <span>{BackendItem.Backend}</span>
                    </td>
                    <td class="MonoKey">{BackendItem.Value}</td>
                    <td class="NoteText">{BackendItem.Notes}</td>
                </tr>
                {/each}
            </tbody>
        </table>
    </div>
</section>

<style>
    .SnippetWrap {
        max-width: 360px;
        margin-bottom: 1.5rem;
    }

    .TableWrap {
        overflow-x: auto;
        border-top: 1px solid var(--BorderDefault);
    }

    .DataTable {
        width: 100%;
        border-collapse: collapse;
        min-width: 500px;
    }

    .DataTable th,
    .DataTable td {
        padding: 0.9rem 0.75rem;
        text-align: left;
        border-bottom: 1px solid rgba(48, 54, 61, 0.72);
    }

    .DataTable th {
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.1em;
        color: var(--TextMuted);
        font-weight: 700;
    }

    .BackendCell {
        display: inline-flex;
        align-items: center;
        gap: 0.6rem;
        font-weight: 700;
        color: var(--TextPrimary);
    }

    .MonoKey {
        font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
        font-size: 0.86rem;
        font-weight: 700;
        color: var(--TextPrimary);
    }

    .NoteText {
        font-size: 0.92rem;
        color: var(--TextSecondary);
    }
</style>