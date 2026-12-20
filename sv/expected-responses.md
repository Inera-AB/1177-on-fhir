# Förväntade svar - 1177-on-FHIR v0.1.0

## Förväntade svar

Svaren är vägledande tills lösningsarkitekturen är fastställd.

### Sökning efter fasta kontakter

* En lyckad sökning SKA ge HTTP 200 och en `Bundle` av typen `searchset`.
* `Bundle` innehåller en `CareTeam`-resurs per fast kontakt, enligt profilen [Fast kontakt](https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition-inera-care-manager.html).
* Refererade resurser (PractitionerRole, Practitioner, Organization och Team) BÖR inkluderas med `_include`, så att konsumenten inte behöver göra fler anrop.
* Om inga fasta kontakter motsvarar sökningen SKA svaret vara en tom `Bundle` med HTTP 200.

Paginering följer de gemensamma API-mönstren på [FHIR på Inera](https://fhir.inera.se).

