# Stage 1: Build the React application
FROM node:18-alpine AS build
WORKDIR /app
# Context will be the 'frontend' folder in the source-code repo
COPY frontend-src/package.json ./
COPY frontend-src/package-lock.json* ./

# This command will print the files in Jenkins console so we can debug if it fails again
RUN ls -la && npm install
COPY frontend-src/ .
RUN npm run build

# Stage 2: Serve the app with Nginx
FROM nginx:alpine
# We will create this custom nginx.conf in the next step
COPY devops-config/Dockerfiles/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
