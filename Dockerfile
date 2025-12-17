# Stage 1: Builder
# Use an official Node.js runtime as a parent image
FROM node:18-alpine AS builder

# Set the working directory
WORKDIR /usr/src/app

# Copy package.json and yarn.lock first to leverage Docker cache
COPY package.json yarn.lock ./

# Install application dependencies
# Using yarn install --frozen-lockfile for meaningful reproducibility
RUN yarn install --frozen-lockfile

# Stage 2: Production
FROM node:18-alpine

# Set the working directory
WORKDIR /usr/src/app

# Copy built node_modules from the builder stage
COPY --from=builder /usr/src/app/node_modules ./node_modules

# Copy the rest of the application source code
COPY . .

# Expose the port defined in the application
EXPOSE 3000

# Define the command to run the application
CMD ["yarn", "start"]
