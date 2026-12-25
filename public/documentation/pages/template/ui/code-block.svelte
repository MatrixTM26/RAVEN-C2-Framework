<script>
  import { CopyTextValue } from "../../static/scripts/clipboard-helper.js";

  export let CommandText = "";
  export let LanguageLabel = "bash";

  let IsCopied = false;

  async function HandleCopyClick() {
    const SuccessState = await CopyTextValue(CommandText);
    if (SuccessState) {
      IsCopied = true;
      setTimeout(() => {
        IsCopied = false;
      }, 1800);
    }
  }
</script>

<div class="OrigamiCard CodeCard">
    <div class="OrigamiCardInner CodeInner">
        <div class="CodeHeader">
            <span class="LangTag">{LanguageLabel}</span>
            <button type="button" class="CopyBtn" on:click={HandleCopyClick} aria-label="Copy command">
                <i class={`${IsCopied ? "fa-solid fa-check" : "fa-regular fa-copy" } FaIconClean`}></i>
                <span>{IsCopied ? "Copied" : "Copy"}</span>
            </button>
        </div>
        <pre class="CodeBody"><code>{CommandText}</code></pre>
    </div>
</div>

<style>
    .CodeCard {
        width: 100%;
    }

    .CodeInner {
        background: var(--BgInset);
    }

    .CodeHeader {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0.5rem 0.95rem;
        background: var(--BgSurface);
        border-bottom: 1px solid var(--BorderDefault);
    }

    .LangTag {
        font-size: 0.74rem;
        text-transform: uppercase;
        letter-spacing: 0.1em;
        color: var(--TextMuted);
        font-weight: 700;
    }

    .CopyBtn {
        display: inline-flex;
        align-items: center;
        gap: 0.42rem;
        font-size: 0.78rem;
        font-weight: 600;
        color: var(--TextSecondary);
        padding: 0.25rem 0.5rem;
        transition: color 0.2s ease;
    }

    .CopyBtn:hover {
        color: var(--TextPrimary);
    }

    .CodeBody {
        padding: 0.95rem 1.05rem;
        overflow-x: auto;
        font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
        font-size: 0.87rem;
        line-height: 1.55;
        color: var(--TextPrimary);
    }
</style>