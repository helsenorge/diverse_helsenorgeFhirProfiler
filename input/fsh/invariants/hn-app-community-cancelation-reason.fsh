Invariant: hn-app-community-cancelation-reason
Description: "Cancelled appointments that are not service category 27 or 30 shall use a cancellation reason from code system 7621."
Severity: #error
Expression: "
((status = 'cancelled'
 and extension('http://hl7.no/fhir/StructureDefinition/no-basis-partof').empty()
 and serviceCategory.coding.where(code = '27' or code = '30').empty())
implies
cancelationReason.coding.where(
  system = 'urn:oid:2.16.578.1.12.4.1.1.7621'
).exists())
and
(
  cancelationReason.coding.where(
    system = 'urn:oid:2.16.578.1.12.4.1.1.7621'
    and code = 'UER'
  ).empty()
  or
  serviceCategory.coding.where(code = '7').exists()
)
"