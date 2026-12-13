FROM alpine:3

# dovi_tool 2.3.4, static binary, checksum verified
RUN apk add --no-cache bash ffmpeg mkvtoolnix \
 && case "$(apk --print-arch)" in \
      x86_64)  sha=1844258e13c26607b32224bf1fa82b595d3b35949f5467405fda560daad32b3f ;; \
      aarch64) sha=b4f22a7db56954efe4ed8d02276d0f991799e84602f3584711be6c9df950cb15 ;; \
      *) echo "unsupported architecture" >&2; exit 1 ;; \
    esac \
 && wget -qO /tmp/dovi.tar.gz "https://github.com/quietvoid/dovi_tool/releases/download/2.3.4/dovi_tool-2.3.4-$(apk --print-arch)-unknown-linux-musl.tar.gz" \
 && echo "$sha  /tmp/dovi.tar.gz" | sha256sum -c - \
 && tar xzf /tmp/dovi.tar.gz -C /usr/local/bin \
 && rm /tmp/dovi.tar.gz

COPY dv7-check dv7-to-dv81 /usr/local/bin/
RUN chmod 755 /usr/local/bin/dv7-check /usr/local/bin/dv7-to-dv81
