# Etapa 1: Construcción (Build)
FROM node:22-alpine AS builder

WORKDIR /usr/src/app

# Copiar archivos de dependencias
COPY package*.json ./

# Instalar todas las dependencias (incluyendo devDependencies para compilar)
RUN npm ci

# Copiar código fuente y configuración de TypeScript/Nest
COPY tsconfig*.json nest-cli.json ./
COPY src/ ./src/

# Compilar la aplicación NestJS a JavaScript (dist/)
RUN npm run build

# Eliminar dependencias de desarrollo y dejar solo dependencias de producción
RUN npm prune --omit=dev

# Etapa 2: Entorno de ejecución de producción (Runner)
FROM node:22-alpine AS runner

WORKDIR /usr/src/app

ENV NODE_ENV=production
ENV PORT=3000

# Usar usuario no privilegiado (proporcionado por la imagen alpine de node)
USER node

# Copiar dependencias de producción y artefactos compilados desde el builder
COPY --chown=node:node --from=builder /usr/src/app/package*.json ./
COPY --chown=node:node --from=builder /usr/src/app/node_modules ./node_modules
COPY --chown=node:node --from=builder /usr/src/app/dist ./dist

EXPOSE 3000

CMD ["node", "dist/main"]
