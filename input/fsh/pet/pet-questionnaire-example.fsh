Instance: Questionnaire-AHD-Example
InstanceOf: AHDQuestionnaire
Description: "Näidis patsiendi elulõpu tahteavaldusest"
Usage: #example
// * meta.versionId = "2.0.0"
* name = "AHD"
* title = "Patsiendi elulõpu tahteavaldus"
* version = "1.1.0"
* subjectType = #Patient
* id = "Questionnaire-AHD-Example"
* url = "https://fhir.ee/qre/Questionnaire-AHD"
* status = #active
* date = "2026-12-07"
* approvalDate = "2026-12-07"
* effectivePeriod.start = "2026-12-07"
* language = #et

// Võib-olla vajab eraldi dokumenditüüpi PETi jaoks ("Elulõpu tahteavaldus" vm)
* code.system = "https://fhir.ee/CodeSystem/dokumendi-tyyp"
* code.code = #18
* code.display = "tahteavaldused"

// PET rakendumine

* item[0].type = #coding
* item[=].linkId = "pet-indication"
* item[=].text = "Soovin, et minu tahteavaldus rakenduks ühe järgmise valikuga"
* item[=].code.system = $PETQ
* item[=].code.display = "Soovin, et minu tahteavaldus rakenduks ühe järgmise valikuga"
* item[=].code.code = #pet-indication
* item[=].required = true
* item[=].repeats = false
* item[=].readOnly = false
* item[=].answerValueSet = $AHDI
// * item[=].answerOption[0].valueCoding.code = #pet-indication-first-choice
// * item[=].answerOption[=].valueCoding.display = "Elu säilitavast ravist keeldumine, kui selle tulemus on mulle vastuvõetamatu"
// * item[=].answerOption[+].valueCoding.code = #pet-indication-second-choice
// * item[=].answerOption[=].valueCoding.display = "Elu säilitavast ravist keeldumine sõltumata ravitulemusest"
// * item[=].answerOption[+].valueCoding.code = #pet-indication-third-choice
// * item[=].answerOption[=].valueCoding.display = "Kõigist ravisekkumistest keeldumine"

//  Esimene valik

* item[+].type = #group
* item[=].linkId = "pet-indication-first"
* item[=].text = "Elu säilitavast ravist keeldumine, kui selle tulemus on mulle vastuvõetamatu"
* item[=].code.system = $PETQ
* item[=].code.display = "Elu säilitavast ravist keeldumine, kui selle tulemus on mulle vastuvõetamatu"
* item[=].code.code = #pet-indication-first-choice
* item[=].repeats = false
* item[=].required = true
* item[=].enableWhen.question = "pet-indication"
* item[=].enableWhen.operator = #=
* item[=].enableWhen.answerCoding = $PETQ#pet-indication-first-choice

* item[=].item[0].type = #coding
* item[=].item[=].linkId = "pet-indication-first.unacceptable-condition"
* item[=].item[=].text = "Minu seisund muutub mulle vastuvõetamatuks, kui"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Minu seisund muutub mulle vastuvõetamatuks, kui"
* item[=].item[=].code.code = #life-quality-is-unacceptable
* item[=].item[=].required = true
* item[=].item[=].repeats = true
* item[=].item[=].readOnly = false
* item[=].item[=].answerValueSet = $UC

* item[=].item[=].item[0].type = #text
* item[=].item[=].item[=].linkId = "pet-indication-first.unacceptable-condition.other"
* item[=].item[=].item[=].text = "Muu"
* item[=].item[=].item[=].code.system = $PETQ
* item[=].item[=].item[=].code.display = "Muu"
* item[=].item[=].item[=].code.code = #other
* item[=].item[=].item[=].enableWhen.question = "pet-indication-first.unacceptable-condition"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding.code = #34
* item[=].item[=].item[=].enableWhen.answerCoding.system = "https://fhir.ee/CodeSystem/vastuvoetamatud-seisundid"
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false 
* item[=].item[=].item[=].readOnly = false
* item[=].item[=].item[=].maxLength = 1000
* item[=].item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/minLength"
* item[=].item[=].item[=].extension[=].valueInteger = 4

* item[=].item[+].type = #text
* item[=].item[=].linkId = "pet-indication-first.other"
* item[=].item[=].text = "Soovin veel lisada"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Soovin veel lisada"
* item[=].item[=].code.code = #wish-to-add
* item[=].item[=].required = false
* item[=].item[=].repeats = false 
* item[=].item[=].readOnly = false
* item[=].item[=].maxLength = 1000

// Tulevane versioon (ei kuulu versiooni 1.1.0)
// * item[=].item[=].item[+].type = #text
// * item[=].item[=].item[=].linkId = "pet-indication-first.other"
// * item[=].item[=].item[=].text = "Soovin veel lisada"
// * item[=].item[=].item[=].code.system = $PETQ
// * item[=].item[=].item[=].code.display = "Soovin veel lisada"
// * item[=].item[=].item[=].code.code = #wish-to-add
// * item[=].item[=].item[=].required = false
// * item[=].item[=].item[=].repeats = false
// * item[=].item[=].item[=].readOnly = false
// * item[=].item[=].item[=].maxLength = 1000


* item[=].item[+].type = #coding
* item[=].item[=].linkId = "pet-indication-first.unacceptable-treatment"
* item[=].item[=].text = "Kui mulle vastuvõetava seisundi saavutamine minu elu säilitamisega ei ole võimalik, siis"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Kui mulle vastuvõetava seisundi saavutamine minu elu säilitamisega ei ole võimalik, siis"
* item[=].item[=].code.code = #pet-indication-first-choice-condition
* item[=].item[=].required = true
* item[=].item[=].repeats = false
* item[=].item[=].readOnly = false
* item[=].item[=].answerValueSet = $QLST
// * item[=].item[=].answerOption[0].valueCoding.code = #no-life-sustaining-treatments
// * item[=].item[=].answerOption[=].valueCoding.display = "Ei soovi ma ühtegi elu säilitavat sekkumist"
// * item[=].item[=].answerOption[+].valueCoding.code = #these-life-sustaining-treatments
// * item[=].item[=].answerOption[=].valueCoding.display = "Ei soovi ma järgmisi elu säilitavaid sekkumisi"

* item[=].item[=].item[0].type = #coding
* item[=].item[=].item[=].linkId = "pet-indication-first.unacceptable-treatment.list"
* item[=].item[=].item[=].text = "Ei soovi ma järgmisi elu säilitavaid sekkumisi"
* item[=].item[=].item[=].code.system = $PETQ
* item[=].item[=].item[=].code.display = "Ei soovi ma järgmisi elu säilitavaid sekkumisi"
* item[=].item[=].item[=].code.code = #these-life-sustaining-treatments
* item[=].item[=].item[=].enableWhen.question = "pet-indication-first.unacceptable-treatment"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = $PETQ#these-life-sustaining-treatments
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = true
* item[=].item[=].item[=].readOnly = false
* item[=].item[=].item[=].answerValueSet = $UT






//teine valik

* item[+].type = #group
* item[=].linkId = "pet-indication-second"
* item[=].text = "Elu säilitavast ravist keeldumine sõltumata ravitulemusest"
* item[=].code.system = $PETQ
* item[=].code.display = "Elu säilitavast ravist keeldumine sõltumata ravitulemusest"
* item[=].code.code = #pet-indication-second-choice
* item[=].repeats = false
* item[=].required = true
* item[=].enableWhen.question = "pet-indication"
* item[=].enableWhen.operator = #=
* item[=].enableWhen.answerCoding = $PETQ#pet-indication-second-choice

* item[=].item[0].type = #coding
* item[=].item[=].linkId = "pet-indication-second.unacceptable-treatment"
* item[=].item[=].text = "Kui minu terviseseisund halveneb nii, et ellu jäämine ilma elu säilitava ravita ei ole võimalik, siis"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Kui minu terviseseisund halveneb nii, et ellu jäämine ilma elu säilitava ravita ei ole võimalik, siis"
* item[=].item[=].code.code = #pet-indication-second-choice-condition
* item[=].item[=].required = true
* item[=].item[=].repeats = false
* item[=].item[=].readOnly = false
* item[=].item[=].answerValueSet = $QLST
// * item[=].item[=].answerOption[0].valueCoding.code = #no-life-sustaining-treatments
// * item[=].item[=].answerOption[=].valueCoding.display = "Ei soovi ma ühtegi elu säilitavat sekkumist"
// * item[=].item[=].answerOption[+].valueCoding.code = #these-life-sustaining-treatments
// * item[=].item[=].answerOption[=].valueCoding.display = "Ei soovi ma järgmisi elu säilitavaid sekkumisi"

* item[=].item[=].item[0].type = #coding
* item[=].item[=].item[=].linkId = "pet-indication-second.unacceptable-treatment.list"
* item[=].item[=].item[=].text = "Ei soovi ma järgmisi elu säilitavaid sekkumisi"
* item[=].item[=].item[=].code.system = $PETQ
* item[=].item[=].item[=].code.display = "Ei soovi ma järgmisi elu säilitavaid sekkumisi"
* item[=].item[=].item[=].code.code = #these-life-sustaining-treatments
* item[=].item[=].item[=].enableWhen.question = "pet-indication-second.unacceptable-treatment"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = $PETQ#these-life-sustaining-treatments
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = true
* item[=].item[=].item[=].readOnly = false
* item[=].item[=].item[=].answerValueSet = $UT

* item[=].item[+].type = #text
* item[=].item[=].linkId = "pet-indication-second.other"
* item[=].item[=].text = "Soovin veel lisada"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Soovin veel lisada"
* item[=].item[=].code.code = #wish-to-add
* item[=].item[=].required = false
* item[=].item[=].repeats = false 
* item[=].item[=].readOnly = false
* item[=].item[=].maxLength = 1000

// Tulevane versioon (ei kuulu versiooni 1.1.0): "Soovin veel lisada" liigub küsimuse "pet-indication-second.unacceptable-treatment.list" alla.
// Siis asendavad allolevad read ülalolevaid ja need tuleb tõsta vahetult selle küsimuse ridade järele.
// * item[=].item[=].item[=].item[0].type = #text
// * item[=].item[=].item[=].item[=].linkId = "pet-indication-second.other"
// * item[=].item[=].item[=].item[=].text = "Soovin veel lisada"
// * item[=].item[=].item[=].item[=].code.system = $PETQ
// * item[=].item[=].item[=].item[=].code.display = "Soovin veel lisada"
// * item[=].item[=].item[=].item[=].code.code = #wish-to-add
// * item[=].item[=].item[=].item[=].required = false
// * item[=].item[=].item[=].item[=].repeats = false
// * item[=].item[=].item[=].item[=].readOnly = false
// * item[=].item[=].item[=].item[=].maxLength = 1000

// Kolmas valik

* item[+].type = #group
* item[=].linkId = "pet-indication-third"
* item[=].text = "Kõigist ravisekkumistest keeldumine"
* item[=].code.system = $PETQ
* item[=].code.display = "Kõigist ravisekkumistest keeldumine"
* item[=].code.code = #pet-indication-third-choice
* item[=].repeats = false
* item[=].required = true
* item[=].enableWhen.question = "pet-indication"
* item[=].enableWhen.operator = #=
* item[=].enableWhen.answerCoding = $PETQ#pet-indication-third-choice

* item[=].item[0].type = #coding
* item[=].item[=].linkId = "pet-indication-third.unacceptable-treatment"
* item[=].item[=].text = "Kui ma olen haigestunud, siis"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Kui ma olen haigestunud, siis"
* item[=].item[=].code.code = #pet-indication-third-choice-condition
* item[=].item[=].required = true
* item[=].item[=].repeats = false
* item[=].item[=].readOnly = false
* item[=].item[=].answerValueSet = $QAT
// * item[=].item[=].answerOption[0].valueCoding.code = #no-life-sustaining-or-health-improving-treatments
// * item[=].item[=].answerOption[=].valueCoding.display = "Ei soovi ma mitte ühtegi haigusest paranemisele suunatud meditsiinilist sekkumist ega elu säilitavat sekkumist"
// * item[=].item[=].answerOption[+].valueCoding.code = #no-life-sustaining-or-health-improving-treatments-despite-palliative
// * item[=].item[=].answerOption[=].valueCoding.display = "Ei soovi ma mitte ühtegi haigusest paranemisele suunatud meditsiinilist sekkumistega elu säilitavat sekkumist, välja arvatud palliatiivravi sekkumised"

* item[=].item[+].type = #text
* item[=].item[=].linkId = "pet-indication-third.other"
* item[=].item[=].text = "Soovin veel lisada"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Soovin veel lisada"
* item[=].item[=].code.code = #wish-to-add
* item[=].item[=].required = false
* item[=].item[=].repeats = false 
* item[=].item[=].readOnly = false
* item[=].item[=].maxLength = 1000


// Palliatiivravi

* item[+].type = #coding
* item[=].linkId = "palliative-treatment"
* item[=].text = "Soovin palliatiivravi"
* item[=].code.system = $PETQ
* item[=].code.display = "Soovin palliatiivravi"
* item[=].code.code = #accept-palliative-care
* item[=].required = true
* item[=].repeats = false
* item[=].readOnly = false
* item[=].enableWhen.question = "pet-indication"
* item[=].enableWhen.operator = #exists
* item[=].enableWhen.answerBoolean = true
* item[=].answerValueSet = $PTA
// * item[=].answerOption[0].valueCoding.code = #palliative-fully
// * item[=].answerOption[=].valueCoding.display = "Täies mahus"
// * item[=].answerOption[+].valueCoding.code = #refuse-specified-treatments
// * item[=].answerOption[=].valueCoding.display = "Ei soovi selliseid sekkumisi"

* item[=].item[0].type = #text
* item[=].item[=].linkId = "palliative-treatment.treatments"
* item[=].item[=].text = "Ei soovi selliseid sekkumisi"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Ei soovi selliseid sekkumisi"
* item[=].item[=].code.code = #refuse-specified-treatments
* item[=].item[=].enableWhen.question = "palliative-treatment"
* item[=].item[=].enableWhen.operator = #=
* item[=].item[=].enableWhen.answerCoding = $PETQ#refuse-specified-treatments
* item[=].item[=].enableBehavior = #any
* item[=].item[=].required = true
* item[=].item[=].repeats = false
* item[=].item[=].readOnly = false
* item[=].item[=].maxLength = 1000
* item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/minLength"
* item[=].item[=].extension[=].valueInteger = 4

// Muud soovid

* item[+].type = #group
* item[=].linkId = "other-preferences"
* item[=].text = "Muud elulõpu juhised ja eelistused, mis ei ole tervishoiutöötajatele kohustuslikud"
* item[=].code.system = $PETQ
* item[=].code.display = "Muud elulõpu juhised ja eelistused, mis ei ole tervishoiutöötajatele kohustuslikud"
* item[=].code.code = #other-preferences
* item[=].required = false
* item[=].repeats = false


* item[=].item[0].type = #coding
* item[=].item[=].linkId = "other-preferences.preferred-death-location"
* item[=].item[=].text = "Minu eelistatud suremispaik on"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Minu eelistatud suremispaik on"
* item[=].item[=].code.code = #death-location-wish
* item[=].item[=].required = false
* item[=].item[=].repeats = false
* item[=].item[=].readOnly = false
* item[=].item[=].answerValueSet = $PDL

* item[=].item[=].item[0].type = #text
* item[=].item[=].item[=].linkId = "other-preferences.preferred-death-location.other"
* item[=].item[=].item[=].text = "Täpsustus"
* item[=].item[=].item[=].code.system = $PETQ
* item[=].item[=].item[=].code.display = "Täpsustus"
* item[=].item[=].item[=].code.code = #specify
* item[=].item[=].item[=].enableWhen.question = "other-preferences.preferred-death-location"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding.code = #99
* item[=].item[=].item[=].enableWhen.answerCoding.system = "https://fhir.ee/CodeSystem/suremispaik"
* item[=].item[=].item[=].enableBehavior = #any
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].readOnly = false
* item[=].item[=].item[=].maxLength = 1000
* item[=].item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/minLength"
* item[=].item[=].item[=].extension[=].valueInteger = 4


* item[=].item[+].linkId = "other-preferences.people-by-side-death"
* item[=].item[=].type = #text
* item[=].item[=].text = "Ma soovin, et minu suremise juures viibivad järgmised inimesed"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Ma soovin, et minu suremise juures viibivad järgmised inimesed"
* item[=].item[=].code.code = #people-beside-death-bed
* item[=].item[=].required = false
* item[=].item[=].repeats = false
* item[=].item[=].readOnly = false
* item[=].item[=].maxLength = 1000

* item[=].item[+].type = #text
* item[=].item[=].linkId = "other-preferences.religious-preferences"
* item[=].item[=].text = "Minu religioossed või muud spirituaalsed eelistused"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Minu religioossed või muud spirituaalsed eelistused"
* item[=].item[=].code.code = #religious-preferences
* item[=].item[=].required = false
* item[=].item[=].repeats = false
* item[=].item[=].readOnly = false
* item[=].item[=].maxLength = 1000

* item[=].item[+].type = #coding
* item[=].item[=].linkId = "other-preferences.actions-after-death"
* item[=].item[=].text = "Minu matmisviisi eelistus on"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Minu matmisviisi eelistus on"
* item[=].item[=].code.code = #burial-wish
* item[=].item[=].required = false
* item[=].item[=].readOnly = false
* item[=].item[=].answerValueSet = $BM


* item[=].item[=].item[+].type = #text
* item[=].item[=].item[=].linkId = "other-preferences.actions-after-death.other"
* item[=].item[=].item[=].text = "Täpsustus"
* item[=].item[=].item[=].code.system = $PETQ
* item[=].item[=].item[=].code.display = "Täpsustus"
* item[=].item[=].item[=].code.code = #specify
* item[=].item[=].item[=].enableWhen.question = "other-preferences.actions-after-death"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding.code = #33
* item[=].item[=].item[=].enableWhen.answerCoding.system = "https://fhir.ee/CodeSystem/eelistatud-matmisviis"
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].readOnly = false
* item[=].item[=].item[=].maxLength = 1000
* item[=].item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/minLength"
* item[=].item[=].item[=].extension[=].valueInteger = 4

* item[=].item[+].type = #text
* item[=].item[=].linkId = "other-preferences.other-wishes"
* item[=].item[=].text = "Muud olulised soovid"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Muud olulised soovid"
* item[=].item[=].code.code = #other-wishes
* item[=].item[=].required = false
* item[=].item[=].readOnly = false
* item[=].item[=].maxLength = 1000

* item[+].type = #group
* item[=].linkId = "confirmation"
* item[=].text = "Kinnitan, et"
* item[=].code.system = $PETQ
* item[=].code.display = "Kinnitan, et"
* item[=].code.code = #confirmation
* item[=].required = true

* item[=].item[+].type = #boolean
* item[=].item[=].linkId = "confirmation.volition"
* item[=].item[=].text = "Olen koostanud tahteavalduse vastavalt oma tahtele ja ilma välise surveta"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Olen koostanud tahteavalduse vastavalt oma tahtele ja ilma välise surveta"
* item[=].item[=].code.code = #confirmation-volition
* item[=].item[=].required = true

* item[=].item[+].type = #boolean
* item[=].item[=].linkId = "confirmation.understand-content"
* item[=].item[=].text = "Mõistan selles tehtud otsuste sisu ja tähendust"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Mõistan selles tehtud otsuste sisu ja tähendust"
* item[=].item[=].code.code = #confirmation-understand-content
* item[=].item[=].required = true

* item[=].item[+].type = #boolean
* item[=].item[=].linkId = "confirmation.modification"
* item[=].item[=].text = "Olen teadlik tahteavalduse muutmise ja tühistamise võimalusest"
* item[=].item[=].code.system = $PETQ
* item[=].item[=].code.display = "Olen teadlik tahteavalduse muutmise ja tühistamise võimalusest"
* item[=].item[=].code.code = #confirmation-modification
* item[=].item[=].required = true

// * item[=].item[+].type = #boolean
// * item[=].item[=].linkId = "confirmation.sharing"
// * item[=].item[=].text = "Olen teadlik, et mu lähedased võiksid teada tahteavalduse olemasolust"
// * item[=].item[=].code.system = $PETQ
// * item[=].item[=].code.display = "Olen teadlik, et mu lähedased võiksid teada tahteavalduse olemasolust"
// * item[=].item[=].code.code = #confirmation-sharing
// * item[=].item[=].required = true














