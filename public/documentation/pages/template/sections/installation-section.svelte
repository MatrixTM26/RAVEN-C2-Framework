<script>
  import CodeBlock from "../ui/code-block.svelte";

  export let InstallData = {};
  export let IsActive = false;
  export let IsVisible = false;

  let SelectedPlatformId = InstallData.Platforms?.[0]?.Id || "linux";

  $: ActivePlatform = InstallData.Platforms.find((PlatformItem) => PlatformItem.Id === SelectedPlatformId) || InstallData.Platforms[0];

  function SelectPlatform(PlatformId) {
    SelectedPlatformId = PlatformId;
  }
</script>

<section id="Installation" class="DocSection" class:SectionActive={IsActive} class:SectionVisible={IsVisible}>
    <div class="SectionHeader">
        <h2 class="SectionTitle SectionTitleLine">
            <i class="fa-solid fa-terminal FaIconClean"></i>
            <span>{InstallData.Title}</span>
        </h2>
        <p class="SectionDescription">{InstallData.Description}</p>
    </div>

    <div class="PlatformTabs" role="tablist" aria-label="Operating System Commands">
        {#each InstallData.Platforms as PlatformItem}
        <button type="button" role="tab" aria-selected={SelectedPlatformId===PlatformItem.Id} class="PlatformTab"
            class:PlatformTabActive={SelectedPlatformId===PlatformItem.Id} on:click={()=>
            SelectPlatform(PlatformItem.Id)}
            >
            <i class={`${PlatformItem.Icon} FaIconClean`}></i>
            <span>{PlatformItem.Label}</span>
        </button>
        {/each}
    </div>

    {#key ActivePlatform.Id}
    <div class="CommandsStack">
        {#each ActivePlatform.Steps as StepItem}
        <div class="StepEntry">
            <div class="StepHead">
                <span class="StepIndex">{StepItem.Index}</span>
                <h3 class="StepTitle">{StepItem.Title}</h3>
            </div>
            <CodeBlock CommandText={StepItem.Command} LanguageLabel={StepItem.Language} />
        </div>
        {/each}
    </div>
    {/key}
</section>

<style>
    .PlatformTabs {
        display: flex;
        flex-wrap: wrap;
        gap: 1.5rem;
        border-bottom: 1px solid var(--BorderDefault);
        margin-bottom: 1.75rem;
    }

    .PlatformTab {
        position: relative;
        display: inline-flex;
        align-items: center;
        gap: 0.55rem;
        padding: 0.75rem 0.25rem;
        font-size: 0.94rem;
        font-weight: 700;
        color: var(--TextMuted);
        transition: color 0.2s ease;
    }

    .PlatformTab:hover {
        color: var(--TextPrimary);
    }

    .PlatformTab::after {
        content: "";
        position: absolute;
        left: 0;
        right: 0;
        bottom: -1px;
        height: 2px;
        background: var(--RainbowGradient);
        background-size: 280% 100%;
        transform: scaleX(0);
        transition: transform 0.28s cubic-bezier(0.22, 1, 0.36, 1);
    }

    .PlatformTabActive {
        color: var(--TextPrimary);
    }

    .PlatformTabActive::after {
        transform: scaleX(1);
        animation: RainbowFlow 6s linear infinite;
    }

    .CommandsStack {
        display: flex;
        flex-direction: column;
        gap: 1.25rem;
        animation: OrigamiIn 0.32s cubic-bezier(0.22, 1, 0.36, 1);
    }

    .StepEntry {
        display: flex;
        flex-direction: column;
        gap: 0.55rem;
    }

    .StepHead {
        display: flex;
        align-items: baseline;
        gap: 0.75rem;
    }

    .StepIndex {
        font-family: var(--FontDisplay);
        font-size: 1.15rem;
        font-weight: 800;
        color: var(--TextMuted);
    }

    .StepTitle {
        font-size: 1rem;
        font-weight: 700;
        color: var(--TextPrimary);
    }
</style>