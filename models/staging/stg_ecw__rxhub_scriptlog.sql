select
    ID
  , PatientId
  , EncounterId
  , ScriptDate
  , ndccode
  , DrugName
  , Route
  , Quantity
  , Duration
  , doctorId
  , Dosage
from
    {{ source('ecw','rxhub_scriptlog') }}