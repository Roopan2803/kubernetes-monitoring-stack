resource "aws_key_pair" "k8s_key" {
  key_name   = "project-pro"
  public_key = file("/home/roopan/.ssh/k8s-key.pub")
}
