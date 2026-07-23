## AWS WITH DOCKER DEPLOYMENT 

## Image 
It is a project that is not running
## Container
It is project that is in running state

FLOW OF RUN APPLICATION ON DOCKER

First of all we configure DOCKER

then check version docker --version

then we check the image in docker using command docker run "hello-world" This project is not in our system so docker first find on our system and then go to docker hub and pull the project and run it 

Then run Image on Docker

Now it will run a continue running application that's is prompt "docker run -p 80:80 docker/getting-started" 

## Now we built a project and Make its image and deploy it on AWS
First of we create a project and then create Image of that project 

# Creating image
create .dockerignore and put these credential files
crate Dockerfile in project and past below 7 commands 
Select version of node                              "node:24 alphin"
2  create folder in the docker using command 		"workdir /app"
3 now copy all code and move to docker using command 	"copy . ." 
there are two dot one for to select all files and other is for move to docker
4 then install dependencies using 			'npm install --only=production'
npm run install-server --omit=dev if npm version is 8
5 Build image using command     			"npm run build --prefix client"
6 then we tell docker to run command CMD ["npm", "strat", "prefix", "server"]
7 optimization where we make sure do not take credential files like .env .ignore node_modules 
8 Expose port i should allow to give port on which my project is running 

last we open cmd and run command `docker build -t my-node-app .`

## Error 
if we use --omit=dev and put nodemon in our project it give error ~`because of --omit=dev ignore the development depdencies `~ so if we use nodemon we want to put `run npm install` in Dockerfile 

## How to our project on docker hub
step 1 tag project using command docker tag <local-image> <username>/nascare-project:latest
 
docker tag dummy-aws-doc-app rahee049/batch14:latest

step 2 push project on docker

docker push rahee049/batch14:latest 

`it will give error of authorization` it will give u link and a otp open that link and past opt then run 
docker push dummy-aws-doc-app rahee049/batch14:latest and chech the repo on docker hub u can see your project 

now we check is actually uploaed so we close all terminals and run command
`docker run -p 5000:5000 rahee049/batch14:latest`

## how to deploy docker project on aws

step 1 create instance

open instance cmd run commands
`sudo apt-get update` update ubuntu
`sudo apt-get upgrade` upgrade ubuntu

`sudo apt-get install docker.io -y` install docker on aws machine

`docker --version`  check is docker install or not 

then pull your docker project from docker hub using command 
`sudo docker pull your-repo-name`
sudo docker pull rahee049/repo-reelforge

check is image is pulled using command `sudo docker images`

for check which images are in running state   `sudo docker ps`

sudo docker run -d -p 3000:3000 --env-file .env rahee049/repo-reelforge





