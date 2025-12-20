# We only need Nginx because the app is already built
FROM nginx:alpine

# 1. Copy your custom nginx config from the devops repo
COPY devops-config/Dockerfiles/nginx.conf /etc/nginx/conf.d/default.conf

# 2. Copy the PRE-BUILT files from your frontend-repo
# Jenkins will pull the repo into 'frontend-src', so we grab everything inside it
COPY frontend-src/ /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
