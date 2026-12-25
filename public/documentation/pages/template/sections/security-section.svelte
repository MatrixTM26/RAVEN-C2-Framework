<script>
  export let SecurityData = {};
  export let IsActive = false;
  export let IsVisible = false;
</script>

<section id="Security" class="DocSection" class:SectionActive={IsActive} class:SectionVisible={IsVisible}>
    <div class="SectionHeader">
        <h2 class="SectionTitle SectionTitleLine">
            <i class="fa-solid fa-shield-halved FaIconClean"></i>
            <span>{SecurityData.Title}</span>
        </h2>
        <p class="SectionDescription">{SecurityData.Description}</p>
    </div>

    <div class="TransportStrip">
        {#each SecurityData.Transport as SecurityItem}
        <div class="TransportRow">
            <i class={`${SecurityItem.Icon} FaIconClean TransportIcon`}></i>
            <div>
                <h3 class="TransportTitle">{SecurityItem.Title}</h3>
                <p class="TransportDetail">{SecurityItem.Detail}</p>
            </div>
        </div>
        {/each}
    </div>

    <div class="TableWrap">
        <table class="DataTable">
            <thead>
                <tr>
                    <th>Role</th>
                    <th>Authorization Scope</th>
                </tr>
            </thead>
            <tbody>
                {#each SecurityData.Roles as RoleItem}
                <tr>
                    <td class="MonoKey">{RoleItem.Role}</td>
                    <td class="ScopeText">{RoleItem.Scope}</td>
                </tr>
                {/each}
            </tbody>
        </table>
    </div>
</section>

<style>
    .TransportStrip {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
        gap: 1.5rem;
        margin-bottom: 2rem;
    }

    .TransportRow {
        display: flex;
        align-items: flex-start;
        gap: 0.85rem;
    }

    .TransportIcon {
        font-size: 1.05rem;
        color: var(--TextSecondary);
        margin-top: 0.25rem;
    }

    .TransportTitle {
        font-size: 0.98rem;
        font-weight: 700;
        margin-bottom: 0.2rem;
    }

    .TransportDetail {
        font-size: 0.9rem;
        color: var(--TextSecondary);
    }

    .TableWrap {
        overflow-x: auto;
        border-top: 1px solid var(--BorderDefault);
    }

    .DataTable {
        width: 100%;
        border-collapse: collapse;
        min-width: 480px;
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

    .MonoKey {
        font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
        font-size: 0.88rem;
        font-weight: 700;
        color: var(--TextPrimary);
        white-space: nowrap;
    }

    .ScopeText {
        font-size: 0.92rem;
        color: var(--TextSecondary);
    }
</style>