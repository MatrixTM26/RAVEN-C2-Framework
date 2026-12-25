<script>
  export let LegalData = {};
  export let IsActive = false;
  export let IsVisible = false;
</script>

<section id="Legal" class="DocSection" class:SectionActive={IsActive} class:SectionVisible={IsVisible}>
    <div class="SectionHeader">
        <h2 class="SectionTitle SectionTitleLine">
            <i class="fa-solid fa-scale-balanced FaIconClean"></i>
            <span>{LegalData.Title}</span>
        </h2>
    </div>

    <div class="LegalBlock">
        <div class="WarningHead">
            <i class="fa-solid fa-triangle-exclamation FaIconClean WarningIcon"></i>
            <span>{LegalData.WarningTitle}</span>
        </div>

        <div class="ParagraphStack">
            {#each LegalData.Paragraphs as ParagraphText}
            <p>{ParagraphText}</p>
            {/each}
        </div>

        <ul class="Checklist">
            {#each LegalData.Checklist as CheckItem}
            <li>
                <i class="fa-solid fa-check FaIconClean CheckIcon"></i>
                <span>{CheckItem}</span>
            </li>
            {/each}
        </ul>
    </div>
</section>

<style>
    .LegalBlock {
        border-left: 3px solid var(--AccentRed);
        padding: 0.25rem 0 0.25rem 1.35rem;
        display: flex;
        flex-direction: column;
        gap: 1.15rem;
        max-width: 780px;
    }

    .WarningHead {
        display: inline-flex;
        align-items: center;
        gap: 0.6rem;
        font-weight: 700;
        font-size: 0.98rem;
        color: #ff7b72;
    }

    .WarningIcon {
        color: #ff7b72;
    }

    .ParagraphStack {
        display: flex;
        flex-direction: column;
        gap: 0.75rem;
        color: var(--TextSecondary);
        font-size: 0.96rem;
    }

    .Checklist {
        list-style: none;
        display: flex;
        flex-direction: column;
        gap: 0.55rem;
        padding-top: 0.35rem;
    }

    .Checklist li {
        display: flex;
        align-items: flex-start;
        gap: 0.65rem;
        font-size: 0.92rem;
        color: var(--TextPrimary);
    }

    .CheckIcon {
        color: var(--TextSecondary);
        margin-top: 0.28rem;
        font-size: 0.85rem;
    }
</style>