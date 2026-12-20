# Profiler som tjänsten stöder - 1177-on-FHIR v0.1.0

## Profiler som tjänsten stöder

1177 stöder följande profiler. Profilerna definieras i andra IG:er och används här utan ändringar.

### Fasta kontakter

| | | |
| :--- | :--- | :--- |
| [Fast kontakt](https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition-inera-care-manager.html) | JoL-on-FHIR | En invånares fasta kontakt. SKA stödjas. |
| [Team](https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition-inera-managing-team.html) | JoL-on-FHIR | Team som den fasta kontakten nås via. SKA stödjas när producenten anger kontaktväg via team. |
| [Inera Core Patient](https://fhir.inera.se/ig/inera-core/StructureDefinition-inera-core-patient.html) | Inera Core | Invånaren. |
| [Inera Core PractitionerRole](https://fhir.inera.se/ig/inera-core/StructureDefinition-inera-core-practitionerrole.html) | Inera Core | Den fasta kontakten i sin roll vid enheten. |
| [Inera Core Practitioner](https://fhir.inera.se/ig/inera-core/StructureDefinition-inera-core-practitioner.html) | Inera Core | Den fasta kontakten som person. |
| [Inera Core Organization](https://fhir.inera.se/ig/inera-core/StructureDefinition-inera-core-organization.html) | Inera Core | Enhet och vårdgivare där uppdraget finns. |

### Regelverksskiktet

| | | |
| :--- | :--- | :--- |
| [Inera PDL Provenance](https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition-inera-pdl-provenance.html) | Inera PDL och SVOD | Ägarskap för varje fast kontakt. SKA stödjas. |
| [Inera PDL AuditEvent](https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition-inera-pdl-auditevent.html) | Inera PDL och SVOD | Logg över åtkomst. |

Källsystem (`meta.source`) och visning för invånaren (`meta.security`, `NOPAT`) uttrycks enligt [Inera PDL och SVOD](https://fhir.inera.se/ig/inera-pdl-svod/meta.html). Hur 1177 tillämpar regelverksskiktet beskrivs på sidan [Säkerhet, behörighet och spärr](security.md).

