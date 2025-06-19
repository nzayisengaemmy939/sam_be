#!/bin/sh

echo "Running Prisma migrations..."
npx prisma migrate deploy

echo "Starting application..."
npm start
if [ $? -ne 0 ]; then
  echo "Application failed to start."
  exit 1
fi
echo "Application started successfully."
echo "Running tests..."