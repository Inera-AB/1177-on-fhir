# Roller och ansvar - 1177-on-FHIR v0.1.0

## Roller och ansvar

1177-on-FHIR beskriver informationsutbyte mellan en **informationsproducent** och en **informationskonsument**.

Rollerna avser systemens ansvar i informationsutbytet.

| | |
| :--- | :--- |
| **Informationsproducent** | Tillhandahåller information om fasta kontakter för en person och ansvarar för att information som lämnas följer profiler och övriga krav i 1177-on-FHIR. |
| **Informationskonsument** | Efterfrågar information om fasta kontakter och ansvarar för att kunna ta emot, tolka och använda information som följer 1177-on-FHIR. |

### Förväntningar vid implementation

#### Informationsproducent

En informationsproducent SKA:

* kunna ta emot de förfrågningar som definieras för informationsutbytet
* kunna identifiera den person som förfrågan avser
* kunna returnera information om fasta kontakter enligt de FHIR-profiler som definieras i 1177-on-FHIR
* följa de kardinaliteter, terminologibindningar och övriga konformanskrav som gäller för profilerna
* endast lämna information som får tillgängliggöras för den aktuella konsumenten

IG:n ställer inte krav på hur informationen lagras eller struktureras internt hos producenten.

#### Regler för informationen

Regler som gäller informationen om fasta kontakter, oavsett tjänst, finns i JoL-on-FHIR under [Regler för informationen](https://fhir.inera.se/ig/jol-on-fhir/information-rules.html). Producenten SKA följa dem.

#### Informationskonsument

En informationskonsument SKA:

* kunna begära information om fasta kontakter enligt de interaktioner som definieras i 1177-on-FHIR
* kunna ta emot och bearbeta resurser som följer profilerna i 1177-on-FHIR
* kunna hantera de element som markerats som Must Support enligt den betydelse som definieras i IG:n
* kunna hantera ett giltigt svar även när inga fasta kontakter motsvarar förfrågan
* använda informationen i enlighet med de behörighets- och åtkomstregler som gäller för den aktuella tjänsten

### Samspel mellan rollerna

Informationsutbytet initieras när en informationskonsument behöver information om en persons fasta kontakter.

Konsumenten skickar en förfrågan till producenten. Producenten identifierar relevant information och returnerar ett svar enligt profilerna i 1177-on-FHIR. Konsumenten kan därefter använda informationen i sitt eget sammanhang, exempelvis för presentation i en användartjänst.

Förfrågan kommer troligen att föregås av en fråga till ett index som anger vilka producenter som har information om personen, och svaren från flera producenter kommer att sammanställas innan de används. Vilka tjänster som har de rollerna är ännu inte fastställt. Se [Användningsfall](use-cases.md) för den funktionella beskrivningen av flödet. Den tekniska realiseringen beskrivs i en senare version av implementationsguiden.

