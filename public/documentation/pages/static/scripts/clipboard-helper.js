export async function CopyTextValue(TextToCopy) {
    if (navigator.clipboard && window.isSecureContext) {
        await navigator.clipboard.writeText(TextToCopy);
        return true;
    }
    const HiddenArea = document.createElement("textarea");
    HiddenArea.value = TextToCopy;
    HiddenArea.style.position = "fixed";
    HiddenArea.style.left = "-9999px";
    document.body.appendChild(HiddenArea);
    HiddenArea.focus();
    HiddenArea.select();
    const ResultState = document.execCommand("copy");
    document.body.removeChild(HiddenArea);
    return ResultState;
}
