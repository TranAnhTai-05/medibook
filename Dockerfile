# Stage 1: Build frontend bundle (dist/) and compile Node server (server.mjs)
FROM node:22-alpine AS builder

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build \
 && npx esbuild server.ts --bundle --platform=node --format=esm --packages=external --outfile=server.mjs

# Stage 2: Minimal production runtime (~190 MB)
FROM node:22-alpine AS runner

WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

RUN printf '{"name":"medibook","private":true,"type":"module"}\n' > package.json \
 && npm install --no-save --omit=dev express@^4.21.2 dotenv@^17.2.3 @google/genai@^2.4.0 mssql@^12.7.14 mongodb \
 && npm cache clean --force \
 && mkdir -p node_modules/vite \
 && printf '{"name":"vite","type":"module","main":"index.js"}\n' > node_modules/vite/package.json \
 && printf 'export const createServer = () => { throw new Error("Vite dev server disabled in production"); };\n' > node_modules/vite/index.js

COPY --from=builder /app/dist ./dist
COPY --from=builder /app/server.mjs ./server.mjs

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -qO- http://127.0.0.1:3000/api/medical-assistant/status || exit 1

CMD ["node", "server.mjs"]
