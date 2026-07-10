FROM node:24-slim AS base
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME/bin:$PATH"
RUN corepack enable
WORKDIR /app
COPY pnpm-workspace.yaml pnpm-lock.yaml ./

FROM base AS backend
COPY apps/backend/package.json apps/backend/
RUN --mount=type=cache,id=pnpm,target=/pnpm/store pnpm install --filter backend --frozen-lockfile
COPY apps/backend/ apps/backend/
EXPOSE 3000
CMD ["pnpm", "--filter=backend", "dev"]

FROM base AS frontend
COPY apps/frontend/package.json apps/frontend/
RUN --mount=type=cache,id=pnpm,target=/pnpm/store pnpm install --filter frontend --frozen-lockfile
COPY apps/frontend/ apps/frontend/
EXPOSE 5173
CMD ["pnpm", "--filter=frontend", "dev"]