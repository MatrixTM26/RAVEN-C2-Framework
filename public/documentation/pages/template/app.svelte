<script>
  import { onMount } from "svelte";
  import SiteConfig from "../static/data/site-config.json";
  import DocumentationData from "../static/data/documentation-data.json";
  import ScrollProgress from "./ui/scroll-progress.svelte";
  import FloatingNavbar from "./navigation/floating-navbar.svelte";
  import FloatingMenuDrawer from "./navigation/floating-menu-drawer.svelte";
  import HeroSection from "./sections/hero-section.svelte";
  import FeaturesSection from "./sections/features-section.svelte";
  import InstallationSection from "./sections/installation-section.svelte";
  import InterfacesSection from "./sections/interfaces-section.svelte";
  import SecuritySection from "./sections/security-section.svelte";
  import DatabaseSection from "./sections/database-section.svelte";
  import LegalSection from "./sections/legal-section.svelte";
  import FooterBar from "./ui/footer-bar.svelte";

  let ActiveSectionId = "Hero";
  let VisibleSections = { Hero: true };
  let IsMenuOpen = false;

  function HandleNavigate(EventPayload) {
    const TargetId = EventPayload.detail.SectionId;
    const TargetElement = document.getElementById(TargetId);
    if (TargetElement) {
      ActiveSectionId = TargetId;
      VisibleSections = { ...VisibleSections, [TargetId]: true };
      TargetElement.scrollIntoView({ behavior: "smooth", block: "start" });
    }
  }

  function HandleToggleMenu() {
    IsMenuOpen = !IsMenuOpen;
  }

  function HandleCloseMenu() {
    IsMenuOpen = false;
  }

  onMount(() => {
    const SectionNodes = SiteConfig.NavItems
      .map((NavItem) => document.getElementById(NavItem.Id))
      .filter(Boolean);

    const RevealObserver = new IntersectionObserver(
      (Entries) => {
        Entries.forEach((EntryItem) => {
          if (EntryItem.isIntersecting && EntryItem.target?.id) {
            VisibleSections = { ...VisibleSections, [EntryItem.target.id]: true };
          }
        });
      },
      { threshold: 0.08 }
    );

    const ActiveObserver = new IntersectionObserver(
      (Entries) => {
        const VisibleEntry = Entries
          .filter((EntryItem) => EntryItem.isIntersecting)
          .sort((FirstItem, SecondItem) => SecondItem.intersectionRatio - FirstItem.intersectionRatio)[0];
        if (VisibleEntry && VisibleEntry.target && VisibleEntry.target.id) {
          ActiveSectionId = VisibleEntry.target.id;
        }
      },
      {
        rootMargin: "-20% 0px -55% 0px",
        threshold: [0.1, 0.25, 0.5, 0.75]
      }
    );

    SectionNodes.forEach((NodeItem) => {
      RevealObserver.observe(NodeItem);
      ActiveObserver.observe(NodeItem);
    });

    return () => {
      RevealObserver.disconnect();
      ActiveObserver.disconnect();
    };
  });
</script>

<div class="AppShell">
    <ScrollProgress />

    <FloatingNavbar Config={SiteConfig} {ActiveSectionId} on:navigate={HandleNavigate}
        on:togglemenu={HandleToggleMenu} />

    <FloatingMenuDrawer Config={SiteConfig} {ActiveSectionId} {IsMenuOpen} on:navigate={HandleNavigate}
        on:togglemenu={HandleToggleMenu} on:closemenu={HandleCloseMenu} />

    <main class="MainContent">
        <HeroSection HeroData={DocumentationData.Hero} Config={SiteConfig} IsActive={ActiveSectionId==="Hero" }
            IsVisible={Boolean(VisibleSections.Hero)} on:navigate={HandleNavigate} />
        <FeaturesSection FeaturesData={DocumentationData.Features} IsActive={ActiveSectionId==="Features" }
            IsVisible={Boolean(VisibleSections.Features)} />
        <InstallationSection InstallData={DocumentationData.Installation} IsActive={ActiveSectionId==="Installation" }
            IsVisible={Boolean(VisibleSections.Installation)} />
        <InterfacesSection InterfacesData={DocumentationData.Interfaces} IsActive={ActiveSectionId==="Interfaces" }
            IsVisible={Boolean(VisibleSections.Interfaces)} />
        <SecuritySection SecurityData={DocumentationData.Security} IsActive={ActiveSectionId==="Security" }
            IsVisible={Boolean(VisibleSections.Security)} />
        <DatabaseSection DatabaseData={DocumentationData.Database} IsActive={ActiveSectionId==="Database" }
            IsVisible={Boolean(VisibleSections.Database)} />
        <LegalSection LegalData={DocumentationData.Legal} IsActive={ActiveSectionId==="Legal" }
            IsVisible={Boolean(VisibleSections.Legal)} />
        <FooterBar Config={SiteConfig} />
    </main>
</div>