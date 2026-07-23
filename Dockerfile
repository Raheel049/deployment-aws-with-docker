from node:24-alpine
workdir /app
copy . .
run npm install --omit=dev
user node
cmd ["npm", "start"]
expose 3000