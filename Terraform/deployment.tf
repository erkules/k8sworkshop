# Den Ressource-Namen zu ändern ändert die Referenz
# Aber nicht das Objekt
# Terraform könnte trozdem das Objekt löschen/neu erstellen :(

resource "kubernetes_deployment_v1" "example" {
  metadata {
    name = "terraform-example"
    namespace = "terraform-demo"
    labels = {
      test = "MyExampleApp"
    }
  }

  spec {
    replicas =  var.deployement_replica 

    selector {
      match_labels = {
        test = "MyExampleApp"
      }
    }

    template {
      metadata {
        labels = {
          test = "MyExampleApp"
        }
      }

      spec {
        container {
          image = "nginx:1.21.6"
          name  = "example"

          resources {
            limits = {
              cpu    = "0.5"
              memory = "512Mi"
            }
            requests = {
              cpu    = "250m"
              memory = "50Mi"
            }
          }

          liveness_probe {
            http_get {
              path = "/"
              port = 80

              http_header {
                name  = "X-Custom-Header"
                value = "Awesome"
              }
            }

            initial_delay_seconds = 3
            period_seconds        = 3
          }
        }
      }
    }
  }
depends_on = [kubernetes_namespace_v1.demo]
}

