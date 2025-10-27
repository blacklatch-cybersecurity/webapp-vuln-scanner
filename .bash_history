sudo apt update && sudo apt full-upgrade -y
sudo apt autoremove -y
sudo apt install git curl wget vim net-tools nmap whois dnsutils -y
[200~sudo apt install python3 python3-pip -y
~sudo apt install python3 python3-pip -y
sudo apt install python3 python3-pip -y
sudo apt install docker.io docker-compose -y
sudo systemctl enable docker --now
sudo docker pull securecompliance/gvm:latest
sudo docker run -d \
sudo docker run -d --name gvm -p 9392:9392 securecompliance/gvm:latest
sudo docker ps
sudo docker logs gvm | tail -n 30
sudo apt update && sudo apt install -y ufw
sudo ufw enable
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw deny 23/tcp
sudo ufw status verbose
nc -vz 127.0.0.1 23
telnet 127.0.0.1 23
sudo ufw delete deny 23/tcp
sudo apt update
sudo apt install -y nmap nikto gobuster git python3 python3-pip pandoc
sudo reboot
git config --global credential.helper store
git push -u origin main
[200~cd ~/Desktop
~cd ~/Desktop
mkdir Task-5-Network-Traffic-Analysis
cd Task-5-Network-Traffic-Analysis
mv ~/Downloads/capture_task5.pcap .
nano README.md
git init
git add .
git commit -m "Task 5: Wireshark Network Analysis"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main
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
git push -u origin main
git config --global credential.helper store
git push -u origin main
cd ~
git config --global credential.helper store
git push -u origin main
cd blacklatchcybersecurity/Task-5-Network-Traffic-Analysis
cd Task-5-Network-Traffic-Analysis
mkdir Task-5-Network-Traffic-Analysis
cd Task-5-Network-Traffic-Analysis
git push -u origin main
