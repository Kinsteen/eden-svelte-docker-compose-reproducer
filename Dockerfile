FROM oven/bun:1 AS base
WORKDIR /app

# ---
FROM base AS builder

COPY package.json package.json
RUN bun install
COPY . .
RUN bun run build

# ---
FROM oven/bun:1-distroless AS runner
WORKDIR /app

# COPY --from=builder /app/node_modules/@elysiajs /app/node_modules/@elysiajs
COPY --from=builder /app/build ./build

EXPOSE 3000/tcp
ENTRYPOINT ["bun", "run", "/app/build/index.js"]
