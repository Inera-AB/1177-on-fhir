Instanser kan valideras mot profilerna med [HL7 FHIR Validator](https://confluence.hl7.org/display/FHIR/Using+the+FHIR+Validator) och IG-paketet (se [Nedladdningar](downloads.html)):

```sh
java -jar validator_cli.jar instans.json -version 5.0.0 -ig inera.fhir.1177-on-fhir
```

Testmiljö och testdata för 1177 beskrivs i en senare version.
