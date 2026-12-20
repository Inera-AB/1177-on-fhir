# Inledning - 1177-on-FHIR v0.1.0

## Inledning

1177-on-FHIR beskriver hur information utbyts med 1177 via FHIR. Själva informationen beskrivs i [JoL-on-FHIR](https://fhir.inera.se/ig/jol-on-fhir), och grunddata i [Inera Core](https://fhir.inera.se/ig/inera-core). Den här IG:n beskriver det som är specifikt för tjänsten.

### Läsanvisning

Under **Funktionellt**:

* [Profiler som tjänsten stöder](profile-selection.md) visar urvalet av profiler.
* [Användningsfall](use-cases.md) beskriver de situationer där informationen utbyts.
* [Roller och ansvar](roles-and-responsibilities.md) beskriver ansvarsfördelningen mellan producent och konsument.
* [Mappning mot GetCareManagers](mapping-getcaremanagers.md) beskriver hur tjänstekontraktet motsvaras av profilerna.

Under **Implementering** finns REST-interaktioner, förväntade svar, CapabilityStatement, felhantering, säkerhet och testning.

### Kravnivåer

* **SKA** anger ett krav som måste uppfyllas.
* **BÖR** anger en rekommendation. Avsteg kan göras om det finns goda skäl.
* **KAN** anger något som är tillåtet men inte krävs.

### Must Support

Must Support har den betydelse som anges i [JoL-on-FHIR](https://fhir.inera.se/ig/jol-on-fhir/introduction.html#must-support). För 1177 gäller dessutom att konsumenten SKA kunna visa elementet för invånaren när det är relevant.

### Avgränsningar i denna version

* **API:** Interaktioner, sökparametrar, svarets uppbyggnad och felhantering är vägledande tills lösningsarkitekturen är fastställd.
* **Åtkomst och spärr:** Information för spärrkontroll och personuppgiftsansvar beskrivs gemensamt för Ineras tjänster. Se [Säkerhet, behörighet och spärr](security.md).

