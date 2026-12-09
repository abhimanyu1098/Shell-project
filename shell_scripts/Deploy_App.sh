#!/bin/bash

<< Task
Deploy a django app and handle a code for errors
Task

code_clone() {
	echo "Cloning the django app...."
	git clone https://github.com/LondheShubham153/django-notes-app.git
}

install_requirements(){
	echo "Installing dependencies"
	sudo apt-get install docker.io docker compose
}

required_restarts(){
	sudo systemctl enable docker
	sudo systemctl enable nginx
	systemctl restart docker
}

deploy(){

	docker build -t notes-app .
	docker run -d -p 8000:8000 notes-app:latest
	#docker-compose up -d
}

echo "********DEPLOYMENT STARTED*********"

if ! code_clone; then
        echo "The code directory already exist"	
	cd django-notes-app
fi

if ! install_requirements; then
	echo "Installation failed"
	exit 1
fi
if !required_restarts; then
	echo "System fault identified"
	exit 1
fi
if ! deploy; then
	echo "Deployment failed"
fi

echo "********DEPLOYMENT DONE*********"
