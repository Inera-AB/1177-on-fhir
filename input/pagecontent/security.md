Federation och tokentjänst, spärr- och samtyckeskontroll samt gemensam logg beskrivs en gång för alla Ineras tjänster på [FHIR på Inera](https://fhir.inera.se/). Provenance, meta och logg beskrivs i den gemensamma IG:n för PDL och SVOD. Den här sidan anger hur 1177 tillämpar dem.

### Aktörer och behörigheter

Vilka scopes och intyg tjänsten kräver är inte fastställt i denna version.

### Var filtreringen sker

Om spärr- och samtyckesfiltrering görs hos konsument, producent eller i plattformen är inte fastställt i denna version.

---

### Header- och spärrinformation

Tjänstekontraktet GetCareManagers förmedlar information för åtkomstkontroll i en header till varje fast kontakt. Hur motsvarande information uttrycks i FHIR beskrivs gemensamt i regelverksskiktet (IG för PDL och SVOD) och på [FHIR på Inera](https://fhir.inera.se/).

| Element i tjänstekontraktet | Innehåll |
|---|---|
| `careManagerHeader.sourceSystemId` | Källsystem som informationen kommer från. |
| `accessControlHeader.accountableHealthcareProviderId` | Personuppgiftsansvarig vårdgivare. |
| `accessControlHeader.accountableCareUnitId` | Personuppgiftsansvarig vårdenhet. |
| `accessControlHeader.blockComparisonTime` | Dokumentationstidpunkt för spärrkontroll. |
| `accessControlHeader.careProcessId` | Hälsoärende. Realiseras inte i denna version. |

`accessControlHeader.patientId` motsvaras av `CareTeam.subject` och behöver inte förmedlas separat.

---

### Producentens ansvar

Oavsett hur åtkomstkontrollen utformas gäller följande för producenter:

- **Kommentarer.** Endast kommentarer som får visas för invånaren ska anges i `note`. Interna kommentarer som bara är avsedda för vård- och omsorgspersonal förmedlas inte.
- **Skyddade personuppgifter.** Producenten ansvarar för att uppgifter om personal med skyddade personuppgifter inte förmedlas på ett sätt som röjer dem, till exempel i `Practitioner.identifier` och `Practitioner.name`.

Se även [Mappning från GetCareManagers](mapping-getcaremanagers.html).