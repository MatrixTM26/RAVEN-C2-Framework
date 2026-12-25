<script>
  export let InterfacesData = {};
  export let IsActive = false;
  export let IsVisible = false;
</script>

<section id="Interfaces" class="DocSection" class:SectionActive={IsActive} class:SectionVisible={IsVisible}>
    <div class="SectionHeader">
        <h2 class="SectionTitle SectionTitleLine">
            <i class="fa-solid fa-display FaIconClean"></i>
            <span>{InterfacesData.Title}</span>
        </h2>
        <p class="SectionDescription">{InterfacesData.Description}</p>
    </div>

    <div class="CleanGridTwo">
        {#each InterfacesData.Items as ModeItem}
        <article class="OrigamiCard">
            <div class="OrigamiCardInner ModeInner">
                <div class="ModeTop">
                    <i class={`${ModeItem.Icon} FaIconClean ModeIcon`}></i>
                    <span class="ModeMeta">{ModeItem.Meta}</span>
                </div>
                <h3 class="ModeTitle">{ModeItem.Name}</h3>
                <p class="ModeSummary">{ModeItem.Summary}</p>
            </div>
        </article>
        {/each}
    </div>
</section>

<style>
    .ModeInner {
        padding: 1.35rem 1.4rem;
        display: flex;
        flex-direction: column;
        gap: 0.65rem;
    }

    .ModeTop {
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .ModeIcon {
        font-size: 1.2rem;
        color: var(--TextPrimary);
    }

    .ModeMeta {
        font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
        font-size: 0.78rem;
        color: var(--TextMuted);
    }

    .ModeTitle {
        font-size: 1.12rem;
        font-weight: 700;
    }

    .ModeSummary {
        font-size: 0.92rem;
        color: var(--TextSecondary);
    }
</style>