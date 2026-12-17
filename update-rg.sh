az network vnet update \
--resource-group  rg-executionworkflow-dev-uks-001 \
--name vnet-tfworkflow-dev-uks-001  \
--set tags.Environment=prod \
--output none
