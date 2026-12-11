# Sagedus ajas - Küsimustike teenus v1.0.0

## CodeSystem: Sagedus ajas 

This Code system is referenced in the definition of the following value sets:

* [Sagedus ajas loend](ValueSet-sagedus-ajas.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "sagedus-ajas",
  "url" : "https://fhir.ee/CodeSystem/sagedus-ajas",
  "version" : "1.0.0",
  "name" : "Sagedus_CS",
  "title" : "Sagedus ajas",
  "status" : "draft",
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
  "description" : "No actual CS in terminology server. Sageduse mõõtühikud UCUM notatsioonis",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "EST",
      "display" : "Estonia"
    }]
  }],
  "content" : "fragment",
  "concept" : [{
    "code" : "/wk",
    "display" : "nädalas",
    "designation" : [{
      "language" : "en",
      "value" : "per week"
    },
    {
      "language" : "ru"
    }]
  },
  {
    "code" : "/d",
    "display" : "päevas",
    "designation" : [{
      "language" : "en",
      "value" : "per day"
    },
    {
      "language" : "ru"
    }]
  },
  {
    "code" : "/mo",
    "display" : "kuus",
    "designation" : [{
      "language" : "en",
      "value" : "per month"
    },
    {
      "language" : "ru"
    }]
  }]
}

```
