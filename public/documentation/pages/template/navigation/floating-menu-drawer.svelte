<script>
  import { createEventDispatcher } from "svelte";

  export let Config = {};
  export let ActiveSectionId = "Hero";
  export let IsMenuOpen = false;

  const EventDispatcher = createEventDispatcher();

  function SelectSection(SectionId) {
    EventDispatcher("navigate", { SectionId });
    EventDispatcher("closemenu");
  }

  function ToggleDrawer() {
    EventDispatcher("togglemenu");
  }

  function ScrollToTop() {
    window.scrollTo({ top: 0, behavior: "smooth" });
    EventDispatcher("closemenu");
  }
</script>

{#if IsMenuOpen}
<button type="button" class="BackdropLayer" on:click={ToggleDrawer} aria-label="Close Menu Overlay"></button>
<aside class="FloatingPanelWrap" aria-label="Floating Quick Navigation">
    <div class="FloatingPanelInner">
        <div class="PanelHeader">
            <span class="PanelTitle">{Config.BrandName}</span>
            <button type="button" class="CloseBtn" on:click={ToggleDrawer} aria-label="Close Menu">
                <i class="fa-solid fa-xmark FaIconClean"></i>
            </button>
        </div>

        <div class="MenuList">
            {#each Config.NavItems as NavItem}
            <button type="button" class="MenuItem" class:MenuItemActive={ActiveSectionId===NavItem.Id} on:click={()=>
                SelectSection(NavItem.Id)}
                >
                <i class={`${NavItem.Icon} FaIconClean MenuIcon`}></i>
                <span>{NavItem.Label}</span>
            </button>
            {/each}
        </div>

        <div class="QuickLinksRow">
            {#each Config.QuickLinks as LinkItem}
            <a href={LinkItem.Url} target="_blank" rel="noreferrer" class="QuickLinkItem">
                <i class={`${LinkItem.Icon} FaIconClean`}></i>
                <span>{LinkItem.Label}</span>
            </a>
            {/each}
        </div>

        <button type="button" class="ScrollTopBtn" on:click={ScrollToTop}>
            <i class="fa-solid fa-arrow-up FaIconClean"></i>
            <span>Back to Top</span>
        </button>
    </div>
</aside>
{/if}

<button type="button" class="FloatingFab" class:FabActive={IsMenuOpen} on:click={ToggleDrawer}
    aria-label="Toggle Floating Menu">
    <span class="FabInner">
        <i class={`${IsMenuOpen ? "fa-solid fa-xmark" : "fa-solid fa-bars-staggered" } FaIconClean`}></i>
    </span>
</button>

<style>
    .BackdropLayer {
        position: fixed;
        inset: 0;
        z-index: 105;
        background: rgba(9, 12, 16, 0.65);
    }

    .FloatingPanelWrap {
        position: fixed;
        right: 1.25rem;
        bottom: 5rem;
        z-index: 110;
        width: min(300px, calc(100vw - 2rem));
        clip-path: var(--OrigamiCut);
        padding: 1px;
        background: var(--BorderStrong);
        box-shadow: var(--ShadowOrigami);
        animation: OrigamiIn 0.24s cubic-bezier(0.22, 1, 0.36, 1);
    }

    .FloatingPanelInner {
        padding: 1.1rem;
        clip-path: var(--OrigamiCut);
        background: var(--BgSurface);
        display: flex;
        flex-direction: column;
        gap: 0.9rem;
    }

    .PanelHeader {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding-bottom: 0.55rem;
        border-bottom: 1px solid var(--BorderDefault);
    }

    .PanelTitle {
        font-family: var(--FontDisplay);
        font-size: 1rem;
        font-weight: 800;
        letter-spacing: 0.05em;
    }

    .CloseBtn {
        color: var(--TextSecondary);
        font-size: 1rem;
        padding: 0.2rem;
    }

    .CloseBtn:hover {
        color: var(--TextPrimary);
    }

    .MenuList {
        display: flex;
        flex-direction: column;
        gap: 0.15rem;
    }

    .MenuItem {
        position: relative;
        display: flex;
        align-items: center;
        gap: 0.7rem;
        padding: 0.55rem 0.65rem;
        font-size: 0.9rem;
        font-weight: 600;
        color: var(--TextSecondary);
        border-left: 2px solid transparent;
        transition: all 0.2s ease;
    }

    .MenuItem:hover {
        color: var(--TextPrimary);
        background: rgba(255, 255, 255, 0.03);
    }

    .MenuItemActive {
        color: var(--TextPrimary);
        background: rgba(255, 255, 255, 0.04);
        border-image: var(--RainbowGradient) 1;
        border-left-width: 2px;
        border-left-style: solid;
    }

    .MenuIcon {
        width: 18px;
        text-align: center;
        font-size: 0.85rem;
    }

    .QuickLinksRow {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 0.5rem;
        padding-top: 0.65rem;
        border-top: 1px solid var(--BorderDefault);
    }

    .QuickLinkItem {
        display: inline-flex;
        align-items: center;
        gap: 0.45rem;
        font-size: 0.8rem;
        color: var(--TextSecondary);
    }

    .QuickLinkItem:hover {
        color: var(--TextPrimary);
    }

    .ScrollTopBtn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 0.5rem;
        padding: 0.55rem 0.75rem;
        font-size: 0.82rem;
        font-weight: 700;
        color: var(--TextPrimary);
        border-top: 1px solid var(--BorderDefault);
        transition: color 0.2s ease;
    }

    .ScrollTopBtn:hover {
        color: var(--AccentBlue);
    }

    .FloatingFab {
        position: fixed;
        right: 1.25rem;
        bottom: 1.25rem;
        z-index: 112;
        width: 48px;
        height: 48px;
        padding: 1px;
        clip-path: var(--OrigamiCutSm);
        background: var(--BorderStrong);
        box-shadow: var(--ShadowOrigami);
        transition: transform 0.24s cubic-bezier(0.22, 1, 0.36, 1), background 0.25s ease;
    }

    .FloatingFab:hover,
    .FabActive {
        background: var(--RainbowGradient);
        background-size: 260% 260%;
        animation: RainbowFlow 5s linear infinite;
        transform: translateY(-2px);
    }

    .FabInner {
        width: 100%;
        height: 100%;
        clip-path: var(--OrigamiCutSm);
        background: var(--BgSurface);
        display: grid;
        place-items: center;
        font-size: 1.1rem;
        color: var(--TextPrimary);
    }
</style>