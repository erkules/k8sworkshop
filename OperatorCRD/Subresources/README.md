# Subresources
- Disjunkt vom Objekt
  - Separates RBAC
- Lasst uns auch finalizer machen

# RBAC

Das ist zwar optional aber wir haben zwei Role(Bindings) mit einem können Durums erstellt etc. werden (gerne einschränken) aber nicht die subresource `status` manipuliert werden. 
Dazu haben wir das Role(binding) für Operator

# Ohne subresource: status

Hat eine CR(D) keine subresource status, kann status wie jeder andere Pfad verändert werden.

```
kubectl patch pizza hallihallo --type=merge -p='{"status": { "order": "received"}}'
kubectl patch pizza hallihallo --type=merge -p='{"status": { "order": "in_production"}}'
kubectl patch pizza hallihallo --type=merge -p='{"status": { "order": "feddisch"}}'
```

# mit subresource: status

```
kubectl patch durum erkan --subresource=status --type=merge -p='{"status": { "order": "received"}}'
kubectl patch durum erkan --subresource=status --type=merge -p='{"status": { "order": "in_production"}}'
kubectl patch durum erkan --subresource=status --type=merge -p='{"status": { "order": "feddisch"}}'
```

# Patch new objects

# !/bin/bash

kubectl get durum -w --output-watch-events --ignore-not-found --no-headers --output="custom-columns=type:type,object_name:object.metadata.name" | while read line ;
do
EVENT=$(echo "$line" | awk '{print $1}')
  RESOURCE_NAME=$(echo "$line" | awk '{print $2}')
  if [ "$EVENT" == "ADDED" ]
then
echo "Durum order ${RESOURCE_NAME} received: $(kubectl get durum erkan -o jsonpath='{.spec.durum}')" # create/update metrics
sleep 1
kubectl patch durum ${RESOURCE_NAME} --subresource=status --type=merge -p='{"status": { "order": "received"}}'
fi
done

# Task

Run it in the cluster -> durum-operator.yaml
