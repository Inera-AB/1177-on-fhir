# 1177-on-FHIR

Tjänste-IG för 1177 i FHIR R5: vilka profiler tjänsten stöder, mappning mot tjänstekontrakt och tjänstens tillämpning av regelverk. Första informationsmängd är Fasta kontakter (ersätter GetCareManagers), flyttad från [CareTeam-IG:n](https://github.com/tobiasblom/Inera-FHIR-CareTeam/tree/feature/careteam).

- CI-bygge: https://inera-ab.github.io/1177-on-fhir
- Canonical: `https://fhir.inera.se/ig/1177-on-fhir`
- Paket: `inera.fhir.1177-on-fhir`
- Beroenden: [Inera Core](https://github.com/Inera-AB/inera-core), [JoL-on-FHIR](https://github.com/Inera-AB/jol-on-fhir), [Inera PDL och SVOD](https://github.com/Inera-AB/inera-pdl-svod)

## Plats i Ineras IG-struktur

| Skikt | IG | Innehåll |
|---|---|---|
| Tjänst | **1177-on-FHIR** (detta repo) | Urval av profiler, mappning mot tjänstekontrakt, tjänstens tillämpning av regelverk |
| Klinisk domän | [JoL-on-FHIR](https://github.com/Inera-AB/jol-on-fhir) | Kliniska profiler och mappning mot informationsmodell |
| Grunddata | [Inera Core](https://github.com/Inera-AB/inera-core) | Patient, Practitioner, PractitionerRole, Organization, HealthcareService |
| Gemensamt | [Inera PDL och SVOD](https://github.com/Inera-AB/inera-pdl-svod) | Provenance, meta och logg |

Gemensamma komponenter (federation, spärrkontroll, API-mönster, logg) beskrivs på [FHIR på Inera](https://fhir.inera.se/). Den här IG:n anger tjänstens val och avvikelser och länkar dit.

## Bygga lokalt

Inera Core och JoL-on-FHIR behöver finnas i paketcachen, vilket de gör när de är släppta.

```sh
sushi .
java -jar input-cache/publisher.jar -ig ig.ini -tx https://tx.fhir.org/r5
```
