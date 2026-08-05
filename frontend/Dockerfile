FROM node:18-slim

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies (remove the committed lockfile first — npm's optional
# dependency resolution for native rollup binaries is unreliable when reusing
# a lockfile generated on a different platform; see npm/cli#4828)
RUN rm -f package-lock.json && npm install

# Copy the rest of the application
COPY . .

# Expose port
EXPOSE 5173

# Start the development server
CMD ["npm", "run", "dev", "--", "--host"]