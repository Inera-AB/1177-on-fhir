Federation och tokentjänst, spärr- och samtyckeskontroll samt gemensam logg beskrivs en gång för alla Ineras tjänster på [FHIR på Inera](https://fhir.inera.se/). Provenance, meta och logg beskrivs i [Inera PDL och SVOD](https://fhir.inera.se/ig/inera-pdl-svod). Den här sidan anger hur 1177 tillämpar dem.

### Tillämpning av regelverksskiktet

| Fråga | 1177 |
|---|---|
| Vilka uppgifter kräver ägarskap? | Varje fast kontakt SKA ha en [Inera PDL Provenance](https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition-inera-pdl-provenance.html). |
| Hur förmedlas Provenance? | Producenten SKA stödja `_revinclude=Provenance:target` vid sökning på `CareTeam`. |
| Visning för invånaren | 1177 SKA inte visa fasta kontakter som är märkta `ej-for-invanare` i `meta.security`. |
| Logg | Inte fastställt i denna version. |

### Aktörer och behörigheter

Vilka scopes och intyg tjänsten kräver är inte fastställt i denna version.

### Var filtreringen sker

Om spärr- och samtyckesfiltrering görs hos konsument, producent eller i plattformen är inte fastställt i denna version.

---

### Header- och spärrinformation

Tjänstekontraktet GetCareManagers förmedlar information för åtkomstkontroll i en header till varje fast kontakt. Motsvarigheten i FHIR beskrivs i [Inera PDL och SVOD](https://fhir.inera.se/ig/inera-pdl-svod/rivta-mappning.html).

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