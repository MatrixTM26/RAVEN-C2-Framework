<script>
  import { onMount } from "svelte";

  let ScrollPercent = 0;

  function UpdateScrollPercent() {
    const DocElement = document.documentElement;
    const MaxScroll = DocElement.scrollHeight - DocElement.clientHeight;
    if (MaxScroll <= 0) {
      ScrollPercent = 0;
      return;
    }
    ScrollPercent = Math.min(100, Math.max(0, (window.scrollY / MaxScroll) * 100));
  }

  onMount(() => {
    UpdateScrollPercent();
    window.addEventListener("scroll", UpdateScrollPercent, { passive: true });
    window.addEventListener("resize", UpdateScrollPercent);
    return () => {
      window.removeEventListener("scroll", UpdateScrollPercent);
      window.removeEventListener("resize", UpdateScrollPercent);
    };
  });
</script>

<div class="ProgressTrack" aria-hidden="true">
    <div class="ProgressBar" style={`width: ${ScrollPercent}%`}></div>
</div>

<style>
    .ProgressTrack {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 2px;
        z-index: 120;
        background: rgba(48, 54, 61, 0.5);
    }

    .ProgressBar {
        height: 100%;
        background: var(--RainbowGradient);
        background-size: 280% 100%;
        animation: RainbowFlow 6s linear infinite;
        transition: width 0.12s linear;
    }
</style>