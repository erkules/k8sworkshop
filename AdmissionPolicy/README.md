# AdmissionPolicy

Wir haben hier eine Teilmenge der AdmissionRegistrations.

Unter Webhooks behandeln wir die Registrierung von eigenen Services.

Hier geht es um das Schreiben von Validation/MutationsPlugins mit CEL.
Sie arbeiten nur auf Basis des Admission-Requests. Also z.B. keine externa Abfragen etc.

Vorteil ist aber auch, dass es direkt im API-Server ausgeführt wird. Was am performantesten ist.
Kyuverno bietet an ValidationPolicies ein eine native ValidadionPolicy/Binding zu übersetzten.
`spec.autogen.validatingAdmissionPolicy.enable: true` 



