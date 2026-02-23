#!/bin/bash

# Terraform

DO_TOKEN=$(sops --decrypt dop_token.enc.tfvars)
terraform -chdir=./terraform init -var="do_token=$DO_TOKEN"
