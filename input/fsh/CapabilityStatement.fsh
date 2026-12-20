Instance: Producent1177FastaKontakter
InstanceOf: CapabilityStatement
Title: "Producent av fasta kontakter för 1177"
Description: "Förmåga som en producent av fasta kontakter SKA ha för att anslutas till 1177. Utkast: sökparametrarna är vägledande tills lösningsarkitekturen är fastställd."
Usage: #definition
* url = "https://fhir.inera.se/ig/1177-on-fhir/CapabilityStatement/producent-fasta-kontakter"
* name = "Producent1177FastaKontakter"
* title = "Producent av fasta kontakter för 1177"
* status = #draft
* experimental = true
* date = "2026-12-20"
* publisher = "Inera AB"
* kind = #requirements
* fhirVersion = #5.0.0
* format[0] = #json
* rest[0].mode = #server
* rest[0].documentation = "Producenten tillhandahåller fasta kontakter och team enligt JoL-on-FHIR, och de resurser i Inera Core som de refererar till."
* rest[0].resource[0].type = #CareTeam
* rest[0].resource[0].supportedProfile[0] = "https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition/riv-care-manager-careteam"
* rest[0].resource[0].supportedProfile[1] = "https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition/riv-managing-team-careteam"
* rest[0].resource[0].interaction[0].code = #search-type
* rest[0].resource[0].interaction[1].code = #read
* rest[0].resource[0].searchInclude[0] = "CareTeam:participant"
* rest[0].resource[0].searchRevInclude[0] = "Provenance:target"
* rest[0].resource[0].searchParam[0].name = "subject"
* rest[0].resource[0].searchParam[0].definition = "http://hl7.org/fhir/SearchParameter/CareTeam-subject"
* rest[0].resource[0].searchParam[0].type = #reference
* rest[0].resource[0].searchParam[0].documentation = "Med modifieraren :identifier och invånarens personnummer som URI, till exempel subject:identifier=http://electronichealth.se/identifier/personnummer|191212121212."
* rest[0].resource[0].searchParam[1].name = "category"
* rest[0].resource[0].searchParam[1].definition = "http://hl7.org/fhir/SearchParameter/CareTeam-category"
* rest[0].resource[0].searchParam[1].type = #token
* rest[0].resource[1].type = #PractitionerRole
* rest[0].resource[1].supportedProfile[0] = "https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-practitionerrole"
* rest[0].resource[1].interaction[0].code = #read
* rest[0].resource[2].type = #Practitioner
* rest[0].resource[2].supportedProfile[0] = "https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-practitioner"
* rest[0].resource[2].interaction[0].code = #read
* rest[0].resource[3].type = #Organization
* rest[0].resource[3].supportedProfile[0] = "https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-organization"
* rest[0].resource[3].interaction[0].code = #read
* rest[0].resource[4].type = #Patient
* rest[0].resource[4].supportedProfile[0] = "https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-patient"
* rest[0].resource[4].interaction[0].code = #read
* rest[0].resource[5].type = #Provenance
* rest[0].resource[5].supportedProfile[0] = "https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition/inera-pdl-provenance"
* rest[0].resource[5].interaction[0].code = #search-type
