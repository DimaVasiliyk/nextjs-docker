# Stage 1 — build
FROM node:20-alpine AS builder

WORKDIR /app

# копіюємо тільки залежності для кешу
COPY package*.json ./

RUN npm ci

# копіюємо код
COPY . .

# білд Next.js
RUN npm run build


# Stage 2 — production
FROM node:20-alpine

WORKDIR /app

ENV NODE_ENV=production

# копіюємо тільки потрібні файли
COPY --from=builder /app/package.json ./
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public

EXPOSE 3000

CMD ["npm", "start"]