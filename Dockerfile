# primera etapa solo para extraer y construir
FROM node:18-alpine AS builder

WORKDIR /app

ADD app.tar.gz /app
# clean install 
RUN npm ci --only=production || npm i --production

# segunda etapa
FROM node:18-alpine

WORKDIR /app

COPY --from=builder /app /app

EXPOSE 3000

CMD ["node", "index.js"]