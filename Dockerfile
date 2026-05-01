FROM oven/bun:1.2-alpine

WORKDIR /app

ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=3000

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

COPY drizzle.config.ts tsconfig.json tsconfig.src.json ./
COPY drizzle ./drizzle
COPY src ./src

RUN mkdir -p /app/uploads

EXPOSE 3000

CMD ["bun", "run", "start"]
