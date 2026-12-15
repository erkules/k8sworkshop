resource "kubernetes_config_map_v1" "example" {
  metadata {
    name      = "example"
    namespace = "terraform-demo"
  }

  data = {
    hello = "world"
  }

  depends_on = [kubernetes_namespace_v1.demo]
# Na irritierend? ja Terraform hat keinen Plan von K8s. 
# Wir referenzieren hier das namsepace-objket mit dem namen demo
# Das erstellt den Namespace terraform-demo /o\
}

