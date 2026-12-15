resource "kubernetes_namespace_v1" "demo" {
  metadata {
    name = "terraform-demo"
  }
}
