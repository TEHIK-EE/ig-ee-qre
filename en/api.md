# QRE FHIR API - Küsimustike teenus v1.0.0

## QRE FHIR API

### Ülevaade

QRE väljastab küsimustikke FHIR R5 ressursina `Questionnaire`. Sellel lehel on kirjas, milliseid päringuid teenus toetab ja mida ta küsimustiku salvestamisel kontrollib. Profiilid ja näidised leiab lehelt [Artefaktid](artifacts.md).

### Aadress ja õigused

Teenuse FHIR-i baasaadress on `[keskkonna aadress]/qre/fhir` ja andmevorming on JSON.

Päring `GET /metadata` tagastab teenuse `CapabilityStatement`-i ja on avatud ka autentimata pärijale. Teised selle lehe päringud nõuavad kehtivat pääsutõendit: lugemiseks ja otsimiseks peab pärijal olema küsimustike lugemise õigus, lisamiseks, muutmiseks ja kustutamiseks kirjutamise õigus. Päringuid, mida sellel lehel ei ole, teenus ei toeta.

### Toetatud profiilid

* [Tervisedeklaratsiooni küsimustik](StructureDefinition-ee-health-declaration-questionnaire.md)
* [Patsiendi elulõpu tahteavalduse küsimustik](StructureDefinition-ahd-questionnaire.md)

### Päringud

| | |
| :--- | :--- |
| `GET /Questionnaire/{id}` | Loeb küsimustiku viimase versiooni. |
| `GET /Questionnaire/{id}/_history/{versionId}` | Loeb küsimustiku kindla versiooni. |
| `GET /Questionnaire/{id}/_history` | Tagastab ühe küsimustiku muudatuste ajaloo. |
| `GET /Questionnaire/_history` | Tagastab kõigi küsimustike muudatuste ajaloo. |
| `GET /Questionnaire?...` | Otsib küsimustikke. |
| `POST /Questionnaire` | Lisab uue küsimustiku. |
| `PUT /Questionnaire/{id}` | Muudab olemasolevat küsimustikku. |
| `DELETE /Questionnaire/{id}` | Kustutab küsimustiku. Kustutada saab igas olekus küsimustikku. |

### Otsinguparameetrid

| | | |
| :--- | :--- | :--- |
| `url` | uri | Küsimustiku kanooniline aadress. |
| `version` | token | Küsimustiku versioon (`Questionnaire.version`), näiteks`1.1.0`. |
| `name` | string | Küsimustiku masinloetav nimi, näiteks`AHD`või`HDECL`. Otsib nime alguse järgi ega erista suur- ja väiketähti; täpse vaste annab`name:exact`. |
| `title` | string | Küsimustiku pealkiri. Otsib pealkirja alguse järgi. |
| `status` | token | Olek:`draft`,`active`või`retired`. |
| `effective` | date | Aeg, mil küsimustik on kasutusel (`effectivePeriod`). |
| `date` | date | Küsimustiku viimase muutmise kuupäev. |
| `questionnaire-code` | token | Küsimustiku kood (`Questionnaire.code`). |
| `item-code` | token | Küsimustikus oleva küsimuse kood. |
| `subject-type` | token | Ressursitüüp, mille kohta küsimustik täidetakse. |
| `publisher` | string | Küsimustiku väljaandja. |
| `_id` | token | Ressursi tehniline identifikaator. |
| `_count` | number | Mitu vastet ühel lehel tagastatakse. Vaikimisi 10. |
| `_page` | number | Mitmes leht tagastatakse. Vaikimisi esimene. |

Teenus toetab ka parameetreid `identifier`, `description`, `combo-code`, `definition`, `context`, `context-type`, `context-quantity`, `context-type-value`, `context-type-quantity` ja `_language`. Selle juhendi profiilid ei luba elemente `identifier`, `description`, `useContext` ega `item.definition`, seepärast ei leia nende järgi otsides ühtegi profiilile vastavat küsimustikku.

Tundmatu otsinguparameetriga päringule vastab teenus veaga (HTTP 400).

Näiteks leiab patsiendi elulõpu tahteavalduse aktiivse küsimustiku päringuga:

```
GET /Questionnaire?url=https://fhir.ee/qre/Questionnaire-AHD&status=active

```

### Salvestamise reeglid

Teenus kontrollib küsimustiku vastavust profiilile, mille küsimustik ise väljal `meta.profile` nimetab. Kui see väli on tühi, jääb profiili kontroll ära; FHIR-i põhistruktuuri kontrollib teenus alati.

Peale profiili kontrollib teenus küsimustiku lisamisel ja muutmisel järgmisi reegleid.

* Väljade `url` ja `version` kombinatsioon peab olema kordumatu, olenemata küsimustiku olekust. Sama kombinatsiooniga küsimustikku ei saa teist korda lisada ja muutmisel ei saa küsimustikule anda kombinatsiooni, mis kuulub juba teisele küsimustikule.
* Sama nimega (`name`) aktiivsetel küsimustikel peab olema sama `url`. Kui teenuses on aktiivne küsimustik, mille nimi algab salvestatava küsimustiku nimega (suur- ja väiketähti ei eristata), peab salvestataval küsimustikul olema sama `url`. Reegel kehtib ka mustandi salvestamisel.
* Mustandit (`draft`) võib muuta, kuid ka mustandi kohta kehtivad `url`-i, versiooni ja nime reeglid.
* Aktiivsel (`active`) küsimustikul võib muuta ainult olekut (`status`, lubatud on `retired`), viimase muutmise kuupäeva (`date`) ja kehtivusaega (`effectivePeriod`). Muutmispäringus tuleb saata kogu küsimustik ja kõik teised väljad peavad jääma samaks. Küsimuste muutmiseks tuleb lisada küsimustiku uus versioon.
* Kehtetuks tunnistatud (`retired`) küsimustikku muuta ei tohi.
* Sama `url`-iga aktiivsete küsimustike kehtivusajad ei tohi kattuda. Teenus võrdleb kuupäevi päeva täpsusega, seega peab uue versiooni kehtivuse algus olema hilisem päev kui eelmise versiooni kehtivuse lõpp. Kui salvestataval aktiivsel küsimustikul kehtivusaega ei ole, loeb teenus selle kattuvaks iga teise sama `url`-iga aktiivse küsimustikuga. Enne uue versiooni aktiveerimist tuleb eelmisele versioonile määrata kehtivuse lõpp või tunnistada see kehtetuks.
* Aktiivses küsimustikus peab igal `group`-tüüpi küsimusel olema vähemalt üks alamküsimus.

Aktiivse küsimustiku sisu muuta ei tohi, seepärast võib vastuseid koguv teenus viidata küsimustikule kujul `url|version`.

Selles juhendis on tervisedeklaratsiooni kohta kaks näidist, millel on sama nimi `HDECL`, kuid eri `url`: [tervisedeklaratsioon](Questionnaire-Questionnaire-health-declaration-with-text.md) ja [CDA-st migreeritud tervisedeklaratsioon](Questionnaire-Questionnaire-health-declaration-cda.md). Nime `HDECL` nõuab mõlemalt tervisedeklaratsiooni profiil. Nimereegli tõttu ei saa neid teenuses korraga kasutada: kui üks neist on aktiivne, siis teist lisada ei saa.

### Vead

Kui küsimustik ei vasta profiilile või rikub mõnda salvestamise reeglit, vastab teenus FHIR-i ressursiga `OperationOutcome`. Klient peab lähtuma HTTP-olekukoodist ja väljast `OperationOutcome.issue` ega tohi sõltuda veateate sõnastusest.

### Lehe ajakohasus

See leht kirjeldab teenuse käitumist. Kui teenuse `CapabilityStatement` või salvestamise reeglid muutuvad, tuleb muuta ka seda lehte.

