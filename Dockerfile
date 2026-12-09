FROM node:22-alpine

WORKDIR /app

# Cria diretório persistente para SQLite e define usuário não-root
RUN mkdir -p /var/data /app/data && chown -R node:node /app /var/data

COPY --chown=node:node package.json ./
COPY --chown=node:node src ./src
COPY --chown=node:node public ./public

USER node

ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=3001
ENV DB_PATH=/var/data/editalhoje.db
ENV FORCE_HTTPS=true

EXPOSE 3001

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -qO- http://127.0.0.1:3001/api/health || exit 1

CMD ["node", "src/server.js"]
