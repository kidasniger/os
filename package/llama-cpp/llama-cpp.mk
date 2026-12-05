LLAMA_CPP_VERSION = b9222
LLAMA_CPP_SITE = $(call github,ggml-org,llama.cpp,$(LLAMA_CPP_VERSION))
LLAMA_CPP_LICENSE = MIT
LLAMA_CPP_LICENSE_FILES = LICENSE
LLAMA_CPP_INSTALL_STAGING = NO
LLAMA_CPP_SUPPORTS_IN_SOURCE_BUILD = NO

# Depuis b9222, llama-cli depend du serveur (server-context) : LLAMA_BUILD_SERVER=ON.
# L'interface web integree est desactivee (telechargement inutile au build).
LLAMA_CPP_CONF_OPTS = \
	-DBUILD_SHARED_LIBS=OFF \
	-DGGML_NATIVE=OFF \
	-DGGML_AVX=ON \
	-DGGML_AVX2=ON \
	-DGGML_FMA=ON \
	-DGGML_F16C=ON \
	-DGGML_OPENMP=OFF \
	-DLLAMA_OPENSSL=OFF \
	-DLLAMA_BUILD_TESTS=OFF \
	-DLLAMA_BUILD_EXAMPLES=OFF \
	-DLLAMA_BUILD_TOOLS=ON \
	-DLLAMA_BUILD_SERVER=ON \
	-DLLAMA_BUILD_UI=OFF

define LLAMA_CPP_BUILD_CMDS
	$(BR2_CMAKE) --build $(LLAMA_CPP_BUILDDIR) --target llama-cli llama-server -- -j$(PARALLEL_JOBS)
endef

define LLAMA_CPP_INSTALL_TARGET_CMDS
	for name in llama-cli llama-server; do \
		bin=$$(find $(LLAMA_CPP_BUILDDIR) -type f -name $$name | head -n 1); \
		test -n "$$bin" || exit 1; \
		$(INSTALL) -D -m 0755 "$$bin" $(TARGET_DIR)/usr/bin/$$name || exit 1; \
	done
endef

$(eval $(cmake-package))
