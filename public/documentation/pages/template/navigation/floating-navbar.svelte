<script>
  import { createEventDispatcher } from "svelte";

  export let Config = {};
  export let ActiveSectionId = "Hero";

  const EventDispatcher = createEventDispatcher();
  const LogoSrc = `${import.meta.env.BASE_URL}${Config.LogoPath}`;

  function SelectSection(SectionId) {
    EventDispatcher("navigate", { SectionId });
  }

  function TriggerMenuToggle() {
    EventDispatcher("togglemenu");
  }
</script>

<header class="NavbarWrap">
    <nav class="FloatingNavbar" aria-label="Primary Navigation">
        <div class="NavbarInner">
            <button type="button" class="BrandButton" on:click={()=> SelectSection("Hero")}>
                <img src={LogoSrc} alt={Config.BrandName} class="BrandLogo" />
                <span class="BrandTitle">{Config.BrandName}</span>
            </button>

            <div class="NavLinks">
                {#each Config.NavItems as NavItem}
                <button type="button" class="NavItemBtn" class:ActiveNavItem={ActiveSectionId===NavItem.Id}
                    on:click={()=> SelectSection(NavItem.Id)}
                    >
                    <i class={`${NavItem.Icon} FaIconClean NavIcon`}></i>
                    <span>{NavItem.Label}</span>
                </button>
                {/each}
            </div>

            <div class="NavActions">
                <a href={Config.RepositoryUrl} target="_blank" rel="noreferrer" class="ActionBtn"
                    aria-label="GitHub Repository">
                    <i class="fa-brands fa-github FaIconClean"></i>
                </a>
                <button type="button" class="ActionBtn MobileTrigger" on:click={TriggerMenuToggle}
                    aria-label="Open Floating Menu">
                    <i class="fa-solid fa-bars FaIconClean"></i>
                </button>
            </div>
        </div>
    </nav>
</header>

<style>
    .NavbarWrap {
        position: fixed;
        top: 0.85rem;
        left: 0;
        right: 0;
        z-index: 100;
        display: flex;
        justify-content: center;
        padding: 0 1rem;
        pointer-events: none;
    }

    .FloatingNavbar {
        pointer-events: auto;
        width: min(1080px, 100%);
        clip-path: var(--OrigamiCutSm);
        padding: 1px;
        background: var(--BorderDefault);
        box-shadow: var(--ShadowOrigami);
    }

    .NavbarInner {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 0.75rem;
        padding: 0.55rem 0.9rem;
        clip-path: var(--OrigamiCutSm);
        background: rgba(13, 17, 23, 0.9);
        backdrop-filter: blur(18px);
        -webkit-backdrop-filter: blur(18px);
    }

    .BrandButton {
        display: inline-flex;
        align-items: center;
        gap: 0.6rem;
        padding: 0.25rem 0.35rem;
        transition: opacity 0.2s ease;
    }

    .BrandButton:hover {
        opacity: 0.85;
    }

    .BrandLogo {
        width: 26px;
        height: 26px;
        object-fit: contain;
        display: block;
    }

    .BrandTitle {
        font-family: var(--FontDisplay);
        font-size: 1.1rem;
        font-weight: 800;
        letter-spacing: 0.05em;
        color: var(--TextPrimary);
        white-space: nowrap;
    }

    .NavLinks {
        display: flex;
        align-items: center;
        gap: 0.25rem;
        flex-wrap: nowrap;
    }

    .NavItemBtn {
        position: relative;
        display: inline-flex;
        align-items: center;
        gap: 0.42rem;
        padding: 0.44rem 0.78rem;
        font-size: 0.85rem;
        font-weight: 600;
        color: var(--TextSecondary);
        transition: color 0.22s ease;
        white-space: nowrap;
    }

    .NavItemBtn::after {
        content: "";
        position: absolute;
        left: 0.5rem;
        right: 0.5rem;
        bottom: 0.1rem;
        height: 2px;
        background: var(--RainbowGradient);
        background-size: 280% 100%;
        transform: scaleX(0);
        transform-origin: center;
        transition: transform 0.28s cubic-bezier(0.22, 1, 0.36, 1);
    }

    .NavItemBtn:hover {
        color: var(--TextPrimary);
    }

    .ActiveNavItem {
        color: var(--TextPrimary);
    }

    .ActiveNavItem::after {
        transform: scaleX(1);
        animation: RainbowFlow 5s linear infinite;
    }

    .NavIcon {
        font-size: 0.82rem;
    }

    .NavActions {
        display: inline-flex;
        align-items: center;
        gap: 0.65rem;
    }

    .ActionBtn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 34px;
        height: 34px;
        font-size: 1.08rem;
        color: var(--TextSecondary);
        transition: color 0.2s ease, transform 0.2s ease;
    }

    .ActionBtn:hover {
        color: var(--TextPrimary);
        transform: translateY(-1px);
    }

    .MobileTrigger {
        display: none;
    }

    @media (max-width: 960px) {
        .NavLinks {
            display: none;
        }

        .MobileTrigger {
            display: inline-flex;
        }
    }
</style>