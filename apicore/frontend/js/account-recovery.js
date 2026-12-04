const recoveryTitle = document.getElementById("recovery-title");
const requestForm = document.getElementById("recovery-request");
const resetForm = document.getElementById("recovery-reset");
const requestSubmit = requestForm.querySelector("button");
const resetSubmit = resetForm.querySelector("button");
const recoveryStatus = document.getElementById("recovery-status");
const previewLink = document.getElementById("recovery-preview");
const loginLink = document.getElementById("recovery-login");
const retryLink = document.getElementById("recovery-retry");
let recoveryToken = "";

if (driftStore.isDemo) {
  document.getElementById("recovery-instructions").textContent =
    "Usa el correo de tu cuenta de prueba. El enlace se mostrará aquí para simular la recuperación.";
}

function showRecoveryStep() {
  recoveryToken = new URLSearchParams(location.hash.slice(1)).get("token") || "";
  if (!recoveryToken) return;
  history.replaceState(null, "", location.pathname + location.search);
  recoveryTitle.textContent = "Nueva contraseña";
  requestForm.classList.add("hidden");
  resetForm.classList.remove("hidden");
  resetForm.elements.password.focus();
  previewLink.hidden = true;
  recoveryStatus.textContent = "";
}

requestForm.addEventListener("submit", async event => {
  event.preventDefault();
  if (requestSubmit.disabled) return;
  requestSubmit.disabled = true;
  recoveryStatus.textContent = "";
  previewLink.hidden = true;
  try {
    const email = requestForm.elements.email.value.trim().toLowerCase();
    const result = await driftStore.requestPasswordReset({ email });
    if (driftStore.isDemo && result?.previewUrl) {
      previewLink.href = result.previewUrl;
      previewLink.hidden = false;
      recoveryStatus.textContent = "Enlace de prueba generado.";
    } else {
      recoveryStatus.textContent = driftStore.isDemo
        ? "Registra una cuenta de prueba en este navegador para generar un enlace."
        : "Si el correo está registrado, recibirás un enlace de recuperación.";
    }
  } catch {
    recoveryStatus.textContent = "No se pudo solicitar el enlace. Intenta de nuevo.";
  } finally {
    requestSubmit.disabled = false;
  }
});

resetForm.addEventListener("submit", async event => {
  event.preventDefault();
  const { password, confirmation } = resetForm.elements;
  if (password.value !== confirmation.value) {
    recoveryStatus.textContent = "Las contraseñas deben coincidir.";
    confirmation.focus();
    return;
  }
  if (resetSubmit.disabled) return;
  resetSubmit.disabled = true;
  recoveryStatus.textContent = "";
  retryLink.hidden = true;
  try {
    await driftStore.resetPassword({ token: recoveryToken, password: password.value });
    recoveryToken = "";
    resetForm.reset();
    resetForm.classList.add("hidden");
    recoveryStatus.textContent = "Tu contraseña se actualizó. Ya puedes iniciar sesión.";
    loginLink.hidden = false;
    loginLink.focus();
  } catch (error) {
    if ([400, 404, 410].includes(error.status)) {
      recoveryStatus.textContent = "El enlace ya se usó, venció o no es válido.";
      retryLink.hidden = false;
    } else {
      recoveryStatus.textContent = "No se pudo guardar la contraseña. Intenta de nuevo.";
    }
  } finally {
    resetSubmit.disabled = false;
  }
});

window.addEventListener("hashchange", showRecoveryStep);
requestSubmit.disabled = false;
resetSubmit.disabled = false;
showRecoveryStep();
