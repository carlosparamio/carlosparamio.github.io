FROM node:22-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

RUN chown -R node:node /app

USER node

EXPOSE 4321

CMD ["sh", "-c", "rm -f .astro/dev.json && exec npm run dev -- --host"]
