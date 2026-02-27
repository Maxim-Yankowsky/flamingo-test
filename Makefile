CLUSTER_NAME := fleetdm-local
NAMESPACE := fleetdm

.PHONY: all
all: help

## cluster: creates the cluster
.PHONY: cluster
cluster: ## Creates cluster
	kind create cluster --name $(CLUSTER_NAME)

## install: installs helm charts
.PHONY: install
install: ## Installs helm charts
	helm upgrade --install fleetdm ./charts/fleetdm \
		--namespace $(NAMESPACE) \
		--create-namespace

## uninstall: uninstalls helm charts
.PHONY: uninstall
uninstall: ## Uninstalls helm charts
	helm uninstall fleetdm --namespace $(NAMESPACE)

## destroy: destroys kube cluster
.PHONY: destroy
destroy: ## Destroys cluster
	kind delete cluster --name $(CLUSTER_NAME)

## help: just simple help
.PHONY: help
help: ## Show this help
	@echo ''
	@echo 'Usage:'
	@echo '  ${YELLOW}make${RESET} ${GREEN}<target>${RESET}'
	@echo ''
	@echo 'Targets:'
	@awk 'BEGIN {FS = ":.*?## "} { \
		if (/^[a-zA-Z_-]+:.*?##.*$$/) {printf "    ${YELLOW}%-20s${GREEN}%s${RESET}\n", $$1, $$2} \
		else if (/^## .*$$/) {printf "  ${CYAN}%s${RESET}\n", substr($$1,4)} \
		}' $(MAKEFILE_LIST)

