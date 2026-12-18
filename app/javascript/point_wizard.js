(function () {
  // Inicializa cada formulario por pasos una sola vez, incluso si Turbo vuelve a cargar la vista.
  function initializePointWizards() {
    document.querySelectorAll("[data-point-wizard]").forEach(function (form) {
      if (form.dataset.wizardInitialized) return;
      form.dataset.wizardInitialized = "true";

      // Estos atributos conectan el HTML de _form.html.erb con el comportamiento del asistente.
      var panels = Array.from(form.querySelectorAll("[data-step-panel]"));
      var stepButtons = Array.from(form.querySelectorAll("[data-step-jump]"));
      var previousButton = form.querySelector("[data-step-previous]");
      var nextButton = form.querySelector("[data-step-next]");
      var submitButton = form.querySelector("[data-wizard-submit]");
      var progress = form.querySelector("[data-wizard-progress]");
      var progressBar = form.querySelector("[data-wizard-progress-bar]");
      var zoneSelect = form.querySelector("[data-zone-select]");
      var centerSelect = form.querySelector("[data-center-select]");
      var centerHint = form.querySelector("[data-center-hint]");
      var activeStep = Number(form.dataset.initialStep) || 0;

      // Si no hay paneles o botones, no se inicializa el asistente.
      if (!panels.length || !previousButton || !nextButton || !submitButton) return;
      activeStep = Math.min(Math.max(activeStep, 0), panels.length - 1);

      // Copia el valor actual de cada campo al resumen del último paso.
      function updateSummary() {
        form.querySelectorAll("[data-summary-field]").forEach(function (field) {
          var key = field.dataset.summaryField;
          var value = field.tagName === "SELECT"
            ? field.options[field.selectedIndex]?.text
            : field.value;
          if (field.tagName === "SELECT" && !field.value) value = "";

          // Actualiza el resumen solo si existe un elemento correspondiente.
          var summary = form.querySelector('[data-summary-value="' + key + '"]');
          if (summary) summary.textContent = value || "—";
        });
      }

      // Muestra una sola sección y sincroniza navegación, progreso y foco accesible.
      function setStep(step, moveFocus) {
        activeStep = step;
        panels.forEach(function (panel, index) {
          panel.hidden = index !== activeStep;
        });

        stepButtons.forEach(function (button) {
          var index = Number(button.dataset.stepJump);
          var active = index === activeStep;
          button.setAttribute("aria-current", active ? "step" : "false");
          button.disabled = index > activeStep;
          button.classList.toggle("border-blue-300", active);
          button.classList.toggle("bg-blue-50", active);
          button.classList.toggle("text-blue-800", active);
          button.classList.toggle("border-slate-200", !active);
          button.classList.toggle("bg-white", !active);
          button.classList.toggle("text-slate-500", !active);
        });

        previousButton.hidden = activeStep === 0;
        nextButton.hidden = activeStep === panels.length - 1;
        submitButton.hidden = activeStep !== panels.length - 1;

        if (progress) {
          progress.setAttribute("aria-valuenow", String(activeStep + 1));
          progress.setAttribute("aria-valuetext", "Paso " + (activeStep + 1) + " de " + panels.length);
        }
        if (progressBar) {
          progressBar.style.width = ((activeStep + 1) / panels.length * 100) + "%";
        }

        updateSummary();
        if (moveFocus) {
          var heading = panels[activeStep].querySelector("h2");
          if (heading) {
            heading.tabIndex = -1;
            heading.focus();
          }
        }
      }

      // Devuelve el primer campo inválido para detener el avance o el guardado.
      function invalidFieldInStep(step) {
        var fields = panels[step].querySelectorAll("input, select, textarea");
        for (var index = 0; index < fields.length; index += 1) {
          if (!fields[index].checkValidity()) {
            return fields[index];
          }
        }
        return null;
      }

      // Filtra los centros usando el zone_id incluido en cada opción del select.
      function updateCenters() {
        if (!zoneSelect || !centerSelect) return;

        var zoneId = zoneSelect.value;
        var availableCenters = 0;

        Array.from(centerSelect.options).forEach(function (option) {
          if (!option.value) return;

          var matchesZone = zoneId && option.dataset.zoneId === zoneId;
          option.hidden = !matchesZone;
          option.disabled = !matchesZone;
          if (matchesZone) availableCenters += 1;
        });

        centerSelect.disabled = !zoneId;
        if (centerSelect.selectedOptions[0]?.disabled) centerSelect.value = "";

        if (centerHint) {
          centerHint.textContent = !zoneId
            ? "Primero selecciona una zona."
            : availableCenters === 0
              ? "No hay centros de costo registrados para esta zona."
              : "Se muestran los centros asociados a la zona seleccionada.";
        }
        updateSummary();
      }

      // Solo se avanza si la sección visible es válida; desde el resumen se puede volver a editar.
      nextButton.addEventListener("click", function () {
        var invalidField = invalidFieldInStep(activeStep);
        if (invalidField) {
          invalidField.reportValidity();
          return;
        }
        setStep(activeStep + 1, true);
      });

      previousButton.addEventListener("click", function () {
        if (activeStep > 0) setStep(activeStep - 1, true);
      });

      stepButtons.forEach(function (button) {
        button.addEventListener("click", function () {
          var targetStep = Number(button.dataset.stepJump);
          if (targetStep < activeStep) setStep(targetStep, true);
        });
      });

      if (zoneSelect) zoneSelect.addEventListener("change", updateCenters);
      form.addEventListener("input", updateSummary);
      form.addEventListener("change", updateSummary);
      // Esta validación final también cubre envíos que no hayan seguido el flujo normal de botones.
      form.addEventListener("submit", function (event) {
        for (var step = 0; step < panels.length; step += 1) {
          var invalidField = invalidFieldInStep(step);
          if (invalidField) {
            event.preventDefault();
            setStep(step, false);
            invalidField.reportValidity();
            return;
          }
        }
      });

      // Respeta el paso que indicó el servidor tras errores y configura la primera vista.
      updateCenters();
      setStep(activeStep, false);
    });
  }
  // Inicializa los formularios por pasos al cargar la página y tras cada visita con Turbo.
  document.addEventListener("DOMContentLoaded", initializePointWizards);
  document.addEventListener("turbo:load", initializePointWizards);
})();
