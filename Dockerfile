# Use an official Node.js runtime as a parent image
FROM node:18-alpine AS base

# Set the working directory
WORKDIR /app

# Install dependencies
COPY package.json package-lock.json ./
RUN npm install

# Copy all files
COPY . .

# Generate Prisma client
RUN npx prisma generate

# Build the Next.js app
RUN npm run build

# Expose the port
EXPOSE 9000

# Use a startup script to run migrations at runtime
COPY start.sh ./
RUN chmod +x start.sh

# Run migrations + start app
CMD ["./start.sh"]
