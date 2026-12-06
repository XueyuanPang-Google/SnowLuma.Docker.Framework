# syntax=docker/dockerfile:1

# SnowLuma 运行镜像。构建上下文必须包含解包后的 **lite** 发行包
# （SnowLuma-<tag>-linux-<arch>-lite.tar.gz 的内容），完整包会重复携带 node。
FROM node:22-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends tini ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && useradd --create-home --uid 1001 snowluma

WORKDIR /app
COPY snowluma/ /app/

RUN chmod +x /app/launcher.sh \
 && chown -R snowluma:snowluma /app

# 无人值守部署：直接接受 EULA 与隐私政策，缺少任意一项会退回同意页。
ENV NODE_ENV=production \
    SNOWLUMA_ACCEPT_EULA=1 \
    SNOWLUMA_ACCEPT_PRIVACY=1 \
    SNOWLUMA_WEBUI_HOST=0.0.0.0

RUN mkdir -p /app/data && chown -R snowluma:snowluma /app/data
VOLUME ["/app/data"]

EXPOSE 5099
USER snowluma

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["./launcher.sh"]
