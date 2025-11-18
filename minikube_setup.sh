#!/bash/bin

#update Ubuntu server
apt update -y

#install unzip package 
apt install -y unzip

#Install docker and start the docker and check the status
apt install -y docker.io
systemctl enable dokcer 
systemctl status docker 

#install minikube
curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube && rm minikube-linux-amd64

#install Kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
mv kubectl /usr/local/bin/kubectl

#start minikube 
minikube start --driver=docker --force