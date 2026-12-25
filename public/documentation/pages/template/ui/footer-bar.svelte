<script>
  export let Config = {};
  const LogoSrc = `${import.meta.env.BASE_URL}${Config.LogoPath}`;
</script>

<footer class="SiteFooter">
    <div class="FooterBrand">
        <img src={LogoSrc} alt={Config.BrandName} class="FooterLogoImg" />
        <span class="FooterName">{Config.BrandName}</span>
        <span class="FooterCopy">{Config.CopyrightText}</span>
    </div>
    <div class="FooterLinks">
        {#each Config.QuickLinks as LinkItem}
        <a href={LinkItem.Url} target="_blank" rel="noreferrer" class="FooterLink">
            <i class={`${LinkItem.Icon} FaIconClean`}></i>
            <span>{LinkItem.Label}</span>
        </a>
        {/each}
    </div>
</footer>

<style>
    .SiteFooter {
        margin-top: 2rem;
        padding: 1.75rem 0 0.5rem;
        border-top: 1px solid var(--BorderDefault);
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        justify-content: space-between;
        gap: 1.25rem;
    }

    .FooterBrand {
        display: flex;
        align-items: center;
        flex-wrap: wrap;
        gap: 0.65rem;
    }

    .FooterLogoImg {
        width: 24px;
        height: 24px;
        object-fit: contain;
    }

    .FooterName {
        font-family: var(--FontDisplay);
        font-size: 1.15rem;
        font-weight: 800;
        letter-spacing: 0.05em;
    }

    .FooterCopy {
        font-size: 0.84rem;
        color: var(--TextMuted);
    }

    .FooterLinks {
        display: flex;
        flex-wrap: wrap;
        gap: 1.1rem;
    }

    .FooterLink {
        display: inline-flex;
        align-items: center;
        gap: 0.45rem;
        font-size: 0.86rem;
        color: var(--TextSecondary);
        transition: color 0.2s ease;
    }

    .FooterLink:hover {
        color: var(--TextPrimary);
    }
</style>