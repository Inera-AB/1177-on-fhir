# Hem - 1177-on-FHIR v0.1.0

## Hem

### 1177-on-FHIR

1177-on-FHIR är tjänste-IG:n för den som ska ansluta ett system till 1177 med FHIR. Den samlar allt en implementatör av tjänsten behöver:

* vilka profiler tjänsten stöder, hämtade från [JoL-on-FHIR](https://fhir.inera.se/ig/jol-on-fhir) och [Inera Core](https://fhir.inera.se/ig/inera-core)
* mappning mot tjänstekontrakten som tjänsten ersätter
* tjänstens tillämpning av regelverk, till exempel PDL, SVOD, spärr och logg

Gemensamma komponenter, som federation och tokentjänst, spärr- och samtyckeskontroll och gemensamma API-mönster, beskrivs en gång på [FHIR på Inera](https://fhir.inera.se). Den här IG:n anger tjänstens val och avvikelser och länkar dit.

-------

### Informationsmängder i tjänsten

| | | | |
| :--- | :--- | :--- | :--- |
| Fasta kontakter | [Fast kontakt](https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition-inera-care-manager.html),[Team](https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition-inera-managing-team.html) | GetCareManagers | Utkast |

-------

### Målgrupp

* systemleverantörer och tekniska förvaltningar hos vårdgivare som ska producera information till 1177
* system- och lösningsarkitekter
* utvecklare

För läsanvisning och avgränsningar, se [Inledning](introduction.md).

-------

### Beroenden

* HL7 FHIR R5 (5.0.0)
* [Inera Core](https://fhir.inera.se/ig/inera-core) (`inera.fhir.inera-core`)
* [JoL-on-FHIR](https://fhir.inera.se/ig/jol-on-fhir) (`inera.fhir.jol-on-fhir`)
* [Inera PDL och SVOD](https://fhir.inera.se/ig/inera-pdl-svod) (`inera.fhir.inera-pdl-svod`)

