# Sagedus ajas loend - Küsimustike teenus v1.0.0

## ValueSet: Sagedus ajas loend 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "sagedus-ajas",
  "url" : "https://fhir.ee/ValueSet/sagedus-ajas",
  "version" : "1.0.0",
  "name" : "Sagedus_VS",
  "title" : "Sagedus ajas loend",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-11T11:06:05+00:00",
  "publisher" : "TEHIK",
  "contact" : [{
    "name" : "TEHIK",
    "telecom" : [{
      "system" : "url",
      "value" : "https://tehik.ee"
    },
    {
      "system" : "email",
      "value" : "abi@tehik.ee"
    }]
  }],
  "description" : "No actual VS in terminology server. Sageduse mõõtühikud UCUM notatsioonis",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "EST",
      "display" : "Estonia"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir.ee/CodeSystem/sagedus-ajas"
    }]
  }
}

```
