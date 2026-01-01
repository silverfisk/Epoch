# Builder stage
FROM node:lts-trixie-slim AS builder

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install --legacy-peer-deps

# Copy source code
COPY . .


ENV MODEL_NAME=nemotron-3-nano:30b
# Build
RUN npm run build

# Production stage
FROM node:lts-trixie-slim AS runner

WORKDIR /app

# Copy only required artifacts from builder
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./package.json

# Start the application
CMD ["npm", "run", "start"]