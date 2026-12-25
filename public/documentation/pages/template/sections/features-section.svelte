<script>
  export let FeaturesData = {};
  export let IsActive = false;
  export let IsVisible = false;
</script>

<section id="Features" class="DocSection" class:SectionActive={IsActive} class:SectionVisible={IsVisible}>
    <div class="SectionHeader">
        <h2 class="SectionTitle SectionTitleLine">
            <i class="fa-solid fa-bolt FaIconClean"></i>
            <span>{FeaturesData.Title}</span>
        </h2>
        <p class="SectionDescription">{FeaturesData.Description}</p>
    </div>

    <div class="FeatureMatrix">
        {#each FeaturesData.Items as FeatureItem}
        <div class="FeatureRow">
            <i class={`${FeatureItem.Icon} FaIconClean FeatureIcon`}></i>
            <div class="FeatureCopy">
                <h3 class="FeatureTitle">{FeatureItem.Title}</h3>
                <p class="FeatureDesc">{FeatureItem.Description}</p>
            </div>
        </div>
        {/each}
    </div>
</section>

<style>
    .FeatureMatrix {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
        gap: 0 2rem;
    }

    .FeatureRow {
        display: flex;
        align-items: flex-start;
        gap: 0.95rem;
        padding: 1.2rem 0;
        border-bottom: 1px solid rgba(48, 54, 61, 0.72);
        transition: border-color 0.25s ease;
    }

    .FeatureRow:hover {
        border-bottom-color: var(--BorderStrong);
    }

    .FeatureIcon {
        font-size: 1.08rem;
        color: var(--TextSecondary);
        margin-top: 0.25rem;
        width: 22px;
        text-align: center;
        flex-shrink: 0;
        transition: color 0.25s ease;
    }

    .FeatureRow:hover .FeatureIcon {
        color: var(--TextPrimary);
    }

    .FeatureTitle {
        font-size: 1rem;
        font-weight: 700;
        color: var(--TextPrimary);
        margin-bottom: 0.25rem;
    }

    .FeatureDesc {
        font-size: 0.9rem;
        color: var(--TextSecondary);
    }
</style>