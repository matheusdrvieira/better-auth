# ---- Base Bun ----
FROM oven/bun:1 AS base
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=8081

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssl ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

# Instala deps primeiro (cache de camadas)
COPY package.json bun.lockb* ./
RUN bun install --ci

# Copia o resto do projeto
COPY . .

# Gera o client do Prisma
RUN bun prisma generate

EXPOSE 8081

# Healthcheck (ajuste a rota conforme seu app)
HEALTHCHECK --interval=30s --timeout=5s \
    CMD curl -fsS http://localhost:8081/health || exit 1

# Em produção: aplica migrações e sobe o servidor
CMD ["bun", "run", "start:docker"]
