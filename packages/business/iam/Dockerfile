# =============================================================================
# IAM Service — Production
# =============================================================================
# Replace with your stack-specific base image and build steps.
#
# Example (Node.js/TypeScript):
#   FROM node:20-alpine AS builder
#   WORKDIR /app
#   COPY packages/business/iam/ ./service/
#   COPY packages/_shared/ ./shared/
#   RUN cd service && npm ci && npm run build
#
#   FROM node:20-alpine
#   WORKDIR /app
#   COPY --from=builder /app/service/dist ./dist
#   COPY --from=builder /app/service/node_modules ./node_modules
#   EXPOSE 3000
#   CMD ["node", "dist/public/index.js"]
#
# Example (PHP):
#   FROM php:8.3-fpm-alpine
#   WORKDIR /app
#   COPY packages/business/iam/ ./
#   RUN composer install --no-dev
#   EXPOSE 9000
#   CMD ["php-fpm"]
# =============================================================================
