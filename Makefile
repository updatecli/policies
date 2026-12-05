.PHONY: release
release: ## Publish every policy to ghcr.io
	.ci/scripts/release.bash --publish

.PHONY: validate
test: ## Validate that every policy can be published
	.ci/scripts/release.bash

.PHONY: validate
e2e-test: ## Run the end-to-end tests of every policy
	.ci/scripts/release.bash --e2e-test

.PHONY: help
help: ## Show this Makefile's help
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

