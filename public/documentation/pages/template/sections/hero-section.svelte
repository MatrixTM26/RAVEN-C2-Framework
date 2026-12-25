<script>
  import { createEventDispatcher } from "svelte";

  export let HeroData = {};
  export let Config = {};
  export let IsActive = false;
  export let IsVisible = true;

  const EventDispatcher = createEventDispatcher();
  const LogoSrc = `${import.meta.env.BASE_URL}${Config.LogoPath}`;

  function NavigateTarget(TargetId) {
    EventDispatcher("navigate", { SectionId: TargetId });
  }
</script>

<section id="Hero" class="DocSection HeroSection" class:SectionActive={IsActive} class:SectionVisible={IsVisible}>
    <div class="HeroTopRow">
        <img src={LogoSrc} alt={Config.BrandName} class="HeroLogo" />
        <h1 class="HeroHeading">
            <span>{HeroData.TitlePrimary}</span>
            <span class:RainbowText={IsActive}>{HeroData.TitleSecondary}</span>
        </h1>
    </div>

    <p class="HeroSubtitle">{HeroData.Subtitle}</p>

    <div class="HeroActions">
        <button type="button" class="OrigamiCard CtaPrimary" on:click={()=> NavigateTarget(HeroData.PrimaryCtaTarget)}>
            <span class="OrigamiCardInner CtaInner">
                <i class="fa-solid fa-terminal FaIconClean"></i>
                <span>{HeroData.PrimaryCtaLabel}</span>
            </span>
        </button>
        <a href={Config.RepositoryUrl} target="_blank" rel="noreferrer" class="CtaSecondary">
            <i class="fa-brands fa-github FaIconClean"></i>
            <span>{HeroData.SecondaryCtaLabel}</span>
        </a>
    </div>

    <div class="SpecsStrip">
        {#each HeroData.Specs as SpecItem}
        <div class="SpecEntry">
            <i class={`${SpecItem.Icon} FaIconClean SpecIcon`}></i>
            <span class="SpecLabel">{SpecItem.Label}</span>
            <span class="SpecValue">{SpecItem.Value}</span>
        </div>
        {/each}
    </div>
</section>

<style>
    .HeroSection {
        min-height: 70vh;
        display: flex;
        flex-direction: column;
        justify-content: center;
        gap: 1.6rem;
        padding-top: 2.5rem;
    }

    .HeroTopRow {
        display: flex;
        align-items: center;
        flex-wrap: wrap;
        gap: 1.15rem;
    }

    .HeroLogo {
        width: clamp(54px, 8vw, 76px);
        height: clamp(54px, 8vw, 76px);
        object-fit: contain;
    }

    .HeroHeading {
        display: flex;
        align-items: baseline;
        gap: 0.45rem;
        font-family: var(--FontDisplay);
        font-size: clamp(3rem, 9vw, 5.8rem);
        font-weight: 800;
        line-height: 0.95;
        letter-spacing: 0.04em;
    }

    .HeroSubtitle {
        max-width: 620px;
        font-size: clamp(1rem, 1.7vw, 1.18rem);
        color: var(--TextSecondary);
    }

    .HeroActions {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 1.25rem;
        margin-top: 0.35rem;
    }

    .CtaPrimary {
        clip-path: var(--OrigamiCutSm);
    }

    .CtaInner {
        display: inline-flex;
        align-items: center;
        gap: 0.6rem;
        padding: 0.78rem 1.45rem;
        font-size: 0.92rem;
        font-weight: 700;
        clip-path: var(--OrigamiCutSm);
        color: var(--TextPrimary);
    }

    .CtaSecondary {
        display: inline-flex;
        align-items: center;
        gap: 0.5rem;
        font-size: 0.92rem;
        font-weight: 600;
        color: var(--TextSecondary);
        padding: 0.4rem 0;
        border-bottom: 1px solid var(--BorderStrong);
        transition: color 0.2s ease, border-color 0.2s ease;
    }

    .CtaSecondary:hover {
        color: var(--TextPrimary);
        border-color: var(--TextPrimary);
    }

    .SpecsStrip {
        margin-top: 1.8rem;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));
        border-top: 1px solid var(--BorderDefault);
        border-bottom: 1px solid var(--BorderDefault);
    }

    .SpecEntry {
        display: flex;
        align-items: center;
        gap: 0.65rem;
        padding: 1.05rem 0.5rem;
    }

    .SpecIcon {
        color: var(--TextMuted);
        font-size: 1rem;
    }

    .SpecLabel {
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.08em;
        color: var(--TextMuted);
    }

    .SpecValue {
        margin-left: auto;
        font-size: 0.9rem;
        font-weight: 700;
        color: var(--TextPrimary);
        padding-right: 0.75rem;
    }
</style>