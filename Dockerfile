FROM eclipse-temurin:17-jre-alpine

# 先補上基底映像尚未包含的 Alpine 安全修正，再安裝記憶體計算工具
RUN apk upgrade --no-cache && \
    apk add --no-cache curl unzip && \
    curl -sL https://raw.githubusercontent.com/softleader/memory-calculator/refs/heads/main/install.sh | sh -s -- --entrypoint=/

ENTRYPOINT ["/entrypoint.sh"]
