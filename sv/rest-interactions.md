# REST-interaktioner och sökparametrar - 1177-on-FHIR v0.1.0

## REST-interaktioner och sökparametrar

Sökningen nedan följer principerna för 1177. Övriga interaktioner tas fram tillsammans med lösningsarkitekturen.

-------

### Sökning efter fasta kontakter

En konsument som vill hämta en invånares fasta kontakter söker på `CareTeam` med invånarens personnummer, kategorin fast kontakt och följesedlarna:

```
GET [base]/CareTeam?subject:identifier=http://electronichealth.se/identifier/personnummer|191212121212
    &category=fast-kontakt
    &_revinclude=Provenance:target

```

| | |
| :--- | :--- |
| `subject:identifier` | Invånarens personnummer som URI,`system|värde`. Producenten behöver inte ha en Patient-resurs för invånaren. |
| `category` | `fast-kontakt`. Producenten SKA också godta koden med system,`https://fhir.inera.se/ig/jol-on-fhir/CodeSystem/typ-av-careteam-cs|fast-kontakt`. |
| `_revinclude=Provenance:target` | Följesedeln med informationsägare enligt[Inera PDL och SVOD](https://fhir.inera.se/ig/inera-pdl-svod/provenance.html). SKA stödjas. |

Kategorin behövs för att skilja fasta kontakter från team, eftersom båda profilerna bygger på `CareTeam`.

-------

### Avgränsning i denna version

Tjänstekontraktet GetCareManagers har sökvillkor som saknar standardparameter för `CareTeam` i FHIR. De beskrivs inte i denna version.

| | |
| :--- | :--- |
| `careGiverId` | Kräver kedjad sökning via`PractitionerRole.organization`eller en egen`SearchParameter`. |
| `careUnitId` | Som`careGiverId`. |
| `careManagerType` | `CareTeam`saknar sökparameter för`participant.role`. Kräver en egen`SearchParameter`. |
| `careProcessId` | Hälsoärende realiseras inte i denna version. |

Se även [Mappning från GetCareManagers](mapping-getcaremanagers.md).

