import "../styles/theme.css";
import "../styles/layout.css";
import App from "../../template/app.svelte";

const RootElement = document.getElementById("AppRoot");
const ApplicationInstance = new App({
    target: RootElement
});

export default ApplicationInstance;
