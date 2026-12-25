# Bsp zum automatischen Löschen von K8s-Ressourcen

kubectel apply -k . 

# Wir brauchen die Objekt-UID

UID_OWNER=$(kubectl get pod owner -o jsonpath='{.metadata.uid}')

# Nun patchen wir noch die Abhängigkeit in die Pods

kubectl patch pod owned-01 --type=merge -p "{
  \"metadata\": {
    \"ownerReferences\": [{
      \"apiVersion\": \"v1\",
      \"kind\": \"Pod\",
      \"name\": \"owner\",
      \"uid\": \"$UID_OWNER\"
    }]
  }
}"

kubectl patch pod owned-02 --type=merge -p "{
  \"metadata\": {
    \"ownerReferences\": [{
      \"apiVersion\": \"v1\",
      \"kind\": \"Pod\",
      \"name\": \"owner\",
      \"uid\": \"$UID_OWNER\"
    }]
  }
}"
