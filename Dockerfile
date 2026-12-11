FROM node:22-bookworm-slim

# Install Camoufox (Firefox) dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates wget xvfb \
      libgtk-3-0 libdbus-glib-1-2 libxt6 libasound2 libx11-xcb1 \
      libxcomposite1 libxdamage1 libxrandr2 libgbm1 libpango-1.0-0 \
      libcairo2 libatk1.0-0 libatk-bridge2.0-0 libatspi2.0-0 \
      libxkbcommon0 libxfixes3 libnss3 libnspr4 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy package files and install node modules
COPY package.json package-lock.json ./
RUN npm ci

# COPY ALL FILES FIRST so the scripts folder exists
COPY . .

# NOW run the browser install script
RUN npm run browser:install

EXPOSE 8080

CMD ["sh", "-c", "ONE_WEB_HOST=0.0.0.0 ONE_WEB_PASSWORD=$WEB_PASSWORD npm run web -- --port ${PORT:-8080}"]
