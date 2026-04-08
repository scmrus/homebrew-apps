.PHONY: update-ssm-ssh-connect

REPO := scmrus/ssm-ssh-connect
FORMULA := Formula/ssm-ssh-connect.rb

# Update ssm-ssh-connect formula after a release is published.
# Usage: make update-ssm-ssh-connect V=0.3.0
update-ssm-ssh-connect:
ifndef V
	$(error Usage: make update-ssm-ssh-connect V=x.y.z)
endif
	@echo "==> Computing checksums for v$(V)..."
	$(eval SHA_AMD64 := $(shell curl -sL https://github.com/$(REPO)/releases/download/v$(V)/ssm-ssh-connect-darwin-amd64.tar.gz | shasum -a 256 | cut -d' ' -f1))
	$(eval SHA_ARM64 := $(shell curl -sL https://github.com/$(REPO)/releases/download/v$(V)/ssm-ssh-connect-darwin-arm64.tar.gz | shasum -a 256 | cut -d' ' -f1))
	@echo "  amd64: $(SHA_AMD64)"
	@echo "  arm64: $(SHA_ARM64)"
	@echo "==> Updating formula..."
	@sed -i '' \
		-e 's|version ".*"|version "$(V)"|' \
		-e 's|/download/v[^/]*/|/download/v$(V)/|g' \
		$(FORMULA)
	@sed -i '' '0,/sha256 ".*"/{s/sha256 ".*"/sha256 "$(SHA_AMD64)"/;}' $(FORMULA)
	@sed -i '' '/sha256 "$(SHA_AMD64)"/!{0,/sha256 ".*"/{s/sha256 ".*"/sha256 "$(SHA_ARM64)"/;}}' $(FORMULA)
	@echo "==> Committing and pushing..."
	git add $(FORMULA) && \
		git commit -m "Update ssm-ssh-connect to $(V)" && \
		git push origin main
	@echo "==> Done! Formula updated to v$(V)."
