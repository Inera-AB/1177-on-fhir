# Producent av fasta kontakter för 1177 - 1177-on-FHIR v0.1.0

## CapabilityStatement: Producent av fasta kontakter för 1177 (Experimentell) 

 [Rå OpenAPI-Swagger-definitionsfil](../Producent1177FastaKontakter.openapi.json) | [Ladda ner](../Producent1177FastaKontakter.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "Producent1177FastaKontakter",
  "url" : "https://fhir.inera.se/ig/1177-on-fhir/CapabilityStatement/producent-fasta-kontakter",
  "version" : "0.1.0",
  "name" : "Producent1177FastaKontakter",
  "title" : "Producent av fasta kontakter för 1177",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-20",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "Förmåga som en producent av fasta kontakter SKA ha för att anslutas till 1177. Utkast: sökparametrarna är vägledande tills lösningsarkitekturen är fastställd.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "kind" : "requirements",
  "fhirVersion" : "5.0.0",
  "format" : ["json"],
  "rest" : [{
    "mode" : "server",
    "documentation" : "Producenten tillhandahåller fasta kontakter och team enligt JoL-on-FHIR, och de resurser i Inera Core som de refererar till.",
    "resource" : [{
      "type" : "CareTeam",
      "supportedProfile" : ["https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition/inera-care-manager",
      "https://fhir.inera.se/ig/jol-on-fhir/StructureDefinition/inera-managing-team"],
      "interaction" : [{
        "code" : "search-type"
      },
      {
        "code" : "read"
      }],
      "searchInclude" : ["CareTeam:participant"],
      "searchRevInclude" : ["Provenance:target"],
      "searchParam" : [{
        "name" : "subject",
        "definition" : "http://hl7.org/fhir/SearchParameter/CareTeam-subject",
        "type" : "reference",
        "documentation" : "Med modifieraren :identifier och invånarens personnummer som URI, till exempel subject:identifier=http://electronichealth.se/identifier/personnummer|191212121212."
      },
      {
        "name" : "category",
        "definition" : "http://hl7.org/fhir/SearchParameter/CareTeam-category",
        "type" : "token"
      }]
    },
    {
      "type" : "PractitionerRole",
      "supportedProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-practitionerrole"],
      "interaction" : [{
        "code" : "read"
      }]
    },
    {
      "type" : "Practitioner",
      "supportedProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-practitioner"],
      "interaction" : [{
        "code" : "read"
      }]
    },
    {
      "type" : "Organization",
      "supportedProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-organization"],
      "interaction" : [{
        "code" : "read"
      }]
    },
    {
      "type" : "Patient",
      "supportedProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-patient"],
      "interaction" : [{
        "code" : "read"
      }]
    },
    {
      "type" : "Provenance",
      "supportedProfile" : ["https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition/inera-pdl-provenance"],
      "interaction" : [{
        "code" : "search-type"
      }]
    }]
  }]
}

```
