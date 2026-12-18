# The payload generator includes the OpenSSL headers and links with -lcrypto
# and -lz, but the recipe does not depend on them. With the build host's
# compiler it found the host's copies; with the Yocto buildtools compiler
# (blacksail) it does not, and generate_payload.c fails on openssl/ec.h.
DEPENDS:append = " openssl-native zlib-native"
