# Use official Node.js LTS image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY app/package*.json ./

# Install dependencies
RUN npm install

# Copy app source
COPY app/ .

# Expose port
EXPOSE 3000

# Start app
CMD ["npm", "start"]
