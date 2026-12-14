DRA 4 dummis

Das hier funzt hone "Treiber/DS"
Wir legen den ResourceSlice direkt an.
Selbstredend hinter einer DeviceClass.

```
kubectl apply -f RessourceSlice.yaml # achtung nodeName anpassen 
kubectl apply -f DeviceClass.yaml
```

Info: Dieser Mockup funzt nur mit `skipNodeOperations` auskommentiert.
Dafür braucht es aber v1.37 +  FeatureGate DRAOptionalNodeOperations
Ohne stocken die Pods in `ContainerCreating` 


# Version 1: Nur ganze Devices
Geht ohne ResourceClaimTemplate

```
kubectl get resourceclaim
kubectl apply -f deploy.yaml
kubectl get resourceclaim
```

# Version 2: Anteilig

```
kubectl delete -f deploy.yaml
kubctl apply -f deploy-with-resourceclaimtemplate.yaml
```

In einem Fenster:

```
watch kubectl get resourceclaims
```

Und jetzt das Deployment hochskalieren get (anders als in Version 1 mehr als 2 )


# Version 3

Manuell ResourceClaims erstellen
Machen wir nicht

Im PodTemplate:

```
resourceClaims:
- name: gpu
  resourceClaimName: dername # Ja hier fehlt eben noch der ResourceName
```
