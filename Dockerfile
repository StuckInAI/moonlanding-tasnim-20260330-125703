FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm install
COPY . .

FROM node:20-alpine AS production
WORKDIR /app
COPY --from=build /app .
EXPOSE 3000
CMD ["npx", "serve", "-s", ".", "-l", "3000"]
