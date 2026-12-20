1177 stöder följande profiler. Profilerna definieras i andra IG:er och används här utan ändringar.

### Fasta kontakter

| Profil | Definieras i | Roll i tjänsten |
|---|---|---|
| [Fast kontakt](https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition-riv-care-manager-careteam.html) | JoL-on-FHIR | En invånares fasta kontakt. SKA stödjas. |
| [Team](https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition-riv-managing-team-careteam.html) | JoL-on-FHIR | Team som den fasta kontakten nås via. SKA stödjas när producenten anger kontaktväg via team. |
| [Inera Core Patient](https://fhir.inera.se/ig/inera-core/StructureDefinition-inera-core-patient.html) | Inera Core | Invånaren. |
| [Inera Core PractitionerRole](https://fhir.inera.se/ig/inera-core/StructureDefinition-inera-core-practitionerrole.html) | Inera Core | Den fasta kontakten i sin roll vid enheten. |
| [Inera Core Practitioner](https://fhir.inera.se/ig/inera-core/StructureDefinition-inera-core-practitioner.html) | Inera Core | Den fasta kontakten som person. |
| [Inera Core Organization](https://fhir.inera.se/ig/inera-core/StructureDefinition-inera-core-organization.html) | Inera Core | Enhet och vårdgivare där uppdraget finns. |

### Regelverksskiktet

Provenance (ägarskap), meta (visning för patient) och logg beskrivs i den gemensamma IG:n för PDL och SVOD. Vilka delar 1177 tillämpar beskrivs på sidan [Säkerhet, behörighet och spärr](security.html).
