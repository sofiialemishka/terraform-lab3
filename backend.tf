terraform {
  backend "s3" {
    bucket       = "tf-state-lab3-lemishka-sofiia-8"
    key          = "env/dev/var08.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true
  }
}
