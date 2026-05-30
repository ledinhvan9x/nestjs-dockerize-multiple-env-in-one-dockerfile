FROM node:22-alpine AS build

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

# ---------------------

FROM node:22-alpine AS production

WORKDIR /app

COPY --from=build /app/package*.json ./

RUN npm ci --omit=dev

COPY --chown=node:node --from=build /app/dist ./dist

USER node

CMD ["node", "dist/main.js"]
