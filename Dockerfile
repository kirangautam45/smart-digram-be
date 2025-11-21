# Dockerfile (for plain Node.js / JS projects)
FROM node:20-alpine

# create non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /usr/src/app

# install deps
COPY package.json package-lock.json* ./
RUN if [ -f package-lock.json ]; then npm ci --only=production; else npm install --production; fi

# copy app source
COPY . .

USER appuser

ENV NODE_ENV=production
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s \
  CMD wget -qO- --timeout=2 http://localhost:3000/health || exit 1

CMD ["node", "index.js"]
