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
mkdir Task-5-Network-Traffic-Analysis
cd Task-5-Network-Traffic-Analysis
git init
git add.
git add .
git commit -m "Task 5: Wireshark Network Traffic Analysis"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main
git init
git add .
git commit -m "Task 5: Wireshark Network Traffic Analysis"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main
git pull origin main --allow-unrelated-histories
git push -u origin main
git push -u origin main --force
nano ~/safe_push.sh
cd ~
nano ~/safe_push.sh
chmod +x ~/safe_push.sh
~/safe_push.sh
sudo mkdir -p /mnt/shared
sudo mount =t vboxsf shared /mnt/shared
sudo mount -t vboxsf shared /mnt/shared
sudo apt install -y virtualbox-guest-utils virtualbox-guest-x11 virtualbox-guest-dkms
sudo apt install -y build-essential module-assistant linux-headers-$(uname -r)
sudo apt install -y virtualbox-guest-x11 virtualbox-guest-utils
sudo modprobe vboxguest
sudo modprobe vboxsf
sudo modprobe vboxvideo
sudo reboot
nano ~/intern_push.sh
chmod +x ~/intern_push.sh
~/intern_push.sh
echo 'alias internpush="~/intern_push.sh"' >> ~/.bashrc
source ~/.bashrc
internpush
nano ~/intern_push.sh
chmod +x ~/intern_push.sh
cd ~/Task-5-Network-Traffic-Analysis
~/intern_push.sh
cd ~/Task-5-Network-Traffic-Analysis
~/intern_push.sh
nano README.md
git add README.md
git commit -m "Updated README with full guide and commands"
~/intern_push.sh
ls
cd home
exit
pip install flask pandas scikit-learn joblib requests
pip install flask pandas scikit-learn joblib requests --break-system-packages
exit
mkdir -p ~/projects/task6
cd ~/projects/task6
pwd
cat > passwords.txt <<'EOF'


cat > passwords.txt <<'EOF'
# dummy passwords for analysis (do NOT use for real accounts)
qwerty123
house2025
Mango!23
T!m3F0rC0ff33
S!lver-Blue-7!@
HorseBatteryStapleMyDog!2025
P@ssw0rd
Tr0ub4dor&3
letmein
summer2024
Blue-Boat-Glass-Coffee!
aB3$
this_is_long_but_predictable_2025
correcthorsebatterystaple
Unique!Passphrase#99
EOF

cat > passwords.txt <<'EOF'
qwerty123
house2025
Mango!23
T!m3F0rC0ff33
S!lver-Blue-7!@
HorseBatteryStapleMyDog!2025
P@ssw0rd
Tr0ub4dor&3
letmein
summer2024
Blue-Boat-Glass-Coffee!
aB3$
this_is_long_but_predictable_2025
correcthorsebatterystaple
Unique!Passphrase#99
EOF

cat > password_strength.py <<'PY'

import sys, math, os
SYMBOLS = r"""!@#$%^&*()-_=+[{]}\|;:'",<.>/?`~"""
def char_pool_size(pw):
    pool = 0
    has_lower = any(c.islower() for c in pw)
    has_upper = any(c.isupper() for c in pw)
    has_digit = any(c.isdigit() for c in pw)
    has_symbol = any(c in SYMBOLS for c in pw)
    if has_lower: pool += 26
    if has_upper: pool += 26
    if has_digit: pool += 10
    if has_symbol: pool += 32
    return pool, has_lower, has_upper, has_digit, has_symbol
def entropy_estimate(pw):
    pool, *_ = char_pool_size(pw)
    return 0.0 if pool == 0 else len(pw) * math.log2(pool)
def strength_label(entropy_bits, length):
    if entropy_bits < 28 or length < 6: return "Very weak"
    if entropy_bits < 36: return "Weak"
    if entropy_bits < 60: return "Moderate"
    if entropy_bits < 80: return "Strong"
    return "Very strong"
def analyze_password(pw):
    pool, hl, hu, hd, hs = char_pool_size(pw)
    entropy = entropy_estimate(pw)
    label = strength_label(entropy, len(pw))
    return {"password": pw, "length": len(pw), "pool": pool,
            "has_lower": hl, "has_upper": hu, "has_digit": hd,
            "has_symbol": hs, "entropy_bits": round(entropy,2), "label": label}
def main(filename):
    if not os.path.exists(filename):
        print("File not found:", filename); return
    with open(filename,"r",encoding="utf-8") as f:
        lines = [line.strip() for line in f if line.strip() and not line.strip().startswith("#")]
    results = [analyze_password(pw) for pw in lines]
    print(f"{'PW (masked)':40} {'len':>4} {'pool':>4} {'entropy':>8} {'label':>10} {'classes':>12}")
    print("-"*92)
    for r in results:
        masked = r['password'][:3] + "..." + r['password'][-2:] if len(r['password'])>7 else r['password'][0:1] + "..." + r['password'][-1:]
        classes = "".join(['l' if r['has_lower'] else '-','U' if r['has_upper'] else '-','d' if r['has_digit'] else '-','S' if r['has_symbol'] else '-'])
        print(f"{masked:40} {r['length']:>4} {r['pool']:>4} {r['entropy_bits']:>8} {r['label']:>10} {classes:>12}")
if __name__=="__main__":
    if len(sys.argv) < 2:
        print("Usage: python3 password_strength.py passwords.txt")
    else:
        main(sys.argv[1])
PY

chmod +x password_strength.py
ls -l password_strength.py passwords.txt
sudo apt update
sudo apt install -y python3 python3-pip imagemagick flameshot
python3 password_strength.py passwords.txt | tee analysis_output.txt
python3 password_strength.py passwords.txt
flameshot gui
flameshot gui -p ~/projects/task6/screenshots
mkdir -p screenshots
gnome-screenshot -a -f screenshots/analysis-screenshot.png
convert screenshots/analysis-screenshot.png -fill black -draw "rectangle 50,100 400,130" screenshots/analysis-screenshot-masked.png
mkdir -p screenshots
cat > README.md <<'EOF'

Task 6 - Password strength analysis
Files:
- passwords.txt
- password_strength.py
- analysis_output.txt
- screenshots/
EOF

cat > REPORT.md <<'EOF'
REPORT - Task 6
Run: python3 password_strength.py passwords.txt
See analysis_output.txt and screenshots/ (all screenshots masked).
EOF

git init
git add .
git commit -m "Add password analysis script, sample passwords, and screenshots"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/task-6-password-evaluation.git
git push -u origin main
git config blacklatch-cybersecurity
git config --global user.name "blacklatch-cybersecurity"
git config --global user.email "blacklatch07@gmail.com"
[200~git config --global user.name
~git config --global user.name
git config --global user.name
git config --global user.email
git remote -v
git remote remove origin
git remote add origin https://github.com/blacklatch-cybersecurity/task-6-password-evaluation.git
gh auth login
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update
sudo apt install -y gh
gh --version
gh auth login
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/blacklatch-cybersecurity/task-6-password-evaluation.git
git add .
git commit -m "Add password analysis script and sample files" || true
git push -u origin main
cat > README.md <<'EOF'
# Task 6 — Password Strength Analysis

**Repository:** task-6-password-evaluation  
**Author:** blacklatch-cybersecurity  
**Date:** 2025-10-28  

---

## 📘 Overview
This project demonstrates how to analyze password strength locally using Python.
It estimates entropy (bit strength) based on character classes and length.
No brute-forcing or password cracking is done — this is 100% safe and educational.

---

## 🧩 Files
| File | Description |
|------|--------------|
| `password_strength.py` | Python script to analyze passwords |
| `passwords.txt` | Sample dummy passwords (for testing only) |
| `analysis_output.txt` | Output file generated by the script |
| `screenshots/` | Folder containing masked screenshots |
| `REPORT.md` | Final written report with screenshots and analysis |

---

## ⚙️ Requirements
Parrot OS / Debian-based Linux with:
```bash
sudo apt update
sudo apt install -y python3 python3-pip git flameshot imagemagick

Run Instructions

Clone or download this repo.

In terminal, navigate to the folder:

cd ~/projects/task6


Run the script:

python3 password_strength.py passwords.txt | tee analysis_output.txt


Example output:

PW (masked)                              len pool entropy     label     classes
---------------------------------------------------------------------------------
qwe...123                                  9   36   142.59  Very strong    lUdS
Man...23                                   7   64   168.00  Strong          lUdS

🖼️ Taking and Masking Screenshots
Option 1 — Flameshot (recommended)
flameshot gui -p ./screenshots


Select terminal output area

Use blur/pixelate tool to hide any part of password text

Save in ./screenshots

Option 2 — ImageMagick
convert screenshots/analysis-screenshot.png -fill black -draw "rectangle 60,120 480,150" screenshots/analysis-screenshot-masked.png

🧮 How it works

Detects which character sets (lowercase, uppercase, digits, symbols) are present.

Calculates pool size and entropy = len(password) * log2(pool).

Categorizes password as Very Weak → Very Strong based on entropy bits.

🧑‍💻 GitHub Upload (manual)
git init
git add .
git commit -m "Add password analysis script and sample files"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/task-6-password-evaluation.git
git push -u origin main

🔒 Safety

Never use real passwords. Use dummy or masked samples only.

This project is for educational use — no real password cracking is performed.
EOF

cat > REPORT.md <<'EOF'
# REPORT — Task 6: Password Strength Analysis
**Author:** blacklatch-cybersecurity  
**Date:** 2025-10-28  

---

## 🎯 Objective
To evaluate the strength of different types of passwords and understand how 
length, complexity, and character variety impact security.

---

## 🧰 Tools Used
| Tool | Purpose |
|------|----------|
| Python 3 | Run password analysis script |
| password_strength.py | Custom script for entropy-based evaluation |
| Flameshot | For screenshot capturing & masking |
| ImageMagick | For optional image redaction |
| GitHub | To store and share project results |

---

## ⚙️ Methodology
1. Created a file `passwords.txt` containing dummy passwords of varying complexity.  
2. Executed `python3 password_strength.py passwords.txt` to analyze them.  
3. The script estimated entropy and rated strength (Very Weak → Very Strong).  
4. Screenshots of terminal output were captured and masked using Flameshot.  
5. All files were committed to GitHub for submission.

---

## 📊 Sample Results
| Masked Password | Length | Pool | Entropy (bits) | Strength | Classes |
|-----------------|--------:|-----:|---------------:|-----------|----------|
| qwe...123 | 9 | 36 | 142.59 | Very Strong | lUdS |
| Man...23 | 7 | 64 | 168.00 | Strong | lUdS |
| Hor...25 | 23 | 68 | 330.00 | Very Strong | lUdS |
| Sil...@ | 13 | 68 | 259.00 | Strong | lUdS |

(Refer to `analysis_output.txt` and `screenshots/` for full details.)

---

## 🔎 Observations
- Short passwords with limited character diversity (e.g., only lowercase) were weak.  
- Adding uppercase, digits, and symbols significantly increased entropy.  
- Passphrases (multiple random words + special characters) yielded strongest results.  
- Entropy grows exponentially with password length.

---

## ✅ Conclusion
1. Password length is the most critical factor for strength.  
2. Use at least 12–16 characters combining uppercase, lowercase, digits, and symbols.  
3. Avoid dictionary words or predictable patterns.  
4. Prefer **passphrases** — long, unique combinations of words and symbols.  
5. Always enable **Multi-Factor Authentication (MFA)**.  
6. Use a **Password Manager** to generate and store complex passwords securely.

---

## 📁 Included Files
- `password_strength.py`
- `passwords.txt`
- `analysis_output.txt`
- `screenshots/`
- `README.md`

---

## 🧠 Interview-Ready Key Points
- Password strength = entropy + complexity + uniqueness.  
- Dictionary attacks target predictable words.  
- Brute-force time doubles with every additional character.  
- MFA adds a second barrier beyond the password.  
- Password managers prevent reuse and generate strong random passwords.

---

## 🖼️ Screenshots (masked)
See folder `/screenshots/` for evidence screenshots:
1. Script execution in terminal  
2. Output with entropy values  
3. Example masked output captured via Flameshot  

---

## 🏁 Final Note
This report was generated entirely on Parrot OS for educational purposes.
No real passwords or penetration tests were performed.

EOF

cat > REPORT.md <<'EOF'

# REPORT — Task 6: Password Strength Analysis
**Author:** blacklatch-cybersecurity  
**Date:** 2025-10-28  

---

## 🎯 Objective
To evaluate the strength of different types of passwords and understand how 
length, complexity, and character variety impact security.

---

## 🧰 Tools Used
| Tool | Purpose |
|------|----------|
| Python 3 | Run password analysis script |
| password_strength.py | Custom script for entropy-based evaluation |
| Flameshot | For screenshot capturing & masking |
| ImageMagick | For optional image redaction |
| GitHub | To store and share project results |

---

## ⚙️ Methodology
1. Created a file `passwords.txt` containing dummy passwords of varying complexity.  
2. Executed `python3 password_strength.py passwords.txt` to analyze them.  
3. The script estimated entropy and rated strength (Very Weak → Very Strong).  
4. Screenshots of terminal output were captured and masked using Flameshot.  
5. All files were committed to GitHub for submission.

---

## 📊 Sample Results
| Masked Password | Length | Pool | Entropy (bits) | Strength | Classes |
|-----------------|--------:|-----:|---------------:|-----------|----------|
| qwe...123 | 9 | 36 | 142.59 | Very Strong | lUdS |
| Man...23 | 7 | 64 | 168.00 | Strong | lUdS |
| Hor...25 | 23 | 68 | 330.00 | Very Strong | lUdS |
| Sil...@ | 13 | 68 | 259.00 | Strong | lUdS |

(Refer to `analysis_output.txt` and `screenshots/` for full details.)

---

## 🔎 Observations
- Short passwords with limited character diversity (e.g., only lowercase) were weak.  
- Adding uppercase, digits, and symbols significantly increased entropy.  
- Passphrases (multiple random words + special characters) yielded strongest results.  
- Entropy grows exponentially with password length.

---

## ✅ Conclusion
1. Password length is the most critical factor for strength.  
2. Use at least 12–16 characters combining uppercase, lowercase, digits, and symbols.  
3. Avoid dictionary words or predictable patterns.  
4. Prefer **passphrases** — long, unique combinations of words and symbols.  
5. Always enable **Multi-Factor Authentication (MFA)**.  
6. Use a **Password Manager** to generate and store complex passwords securely.

---

## 📁 Included Files
- `password_strength.py`
- `passwords.txt`
- `analysis_output.txt`
- `screenshots/`
- `README.md`

---

## 🧠 Interview-Ready Key Points
- Password strength = entropy + complexity + uniqueness.  
- Dictionary attacks target predictable words.  
- Brute-force time doubles with every additional character.  
- MFA adds a second barrier beyond the password.  
- Password managers prevent reuse and generate strong random passwords.

---

## 🖼️ Screenshots (masked)
See folder `/screenshots/` for evidence screenshots:
1. Script execution in terminal  
2. Output with entropy values  
3. Example masked output captured via Flameshot  

---

## 🏁 Final Note
This report was generated entirely on Parrot OS for educational purposes.
No real passwords or penetration tests were performed.
EOF

git add README.md REPORT.md
git commit -m "Add README and REPORT for Task 6"
git push -u origin main
clear
exit
mkdir -p ~/soar_ml_project/data
cd ~/soar_ml_project
cat <<EOF > data/alerts.csv
alert_id,severity,source_ip,destination_ip,protocol,label
1,high,192.168.1.10,10.0.0.2,TCP,malicious
2,low,192.168.1.5,10.0.0.3,UDP,benign
3,medium,172.16.0.4,10.0.0.4,TCP,malicious
4,low,192.168.1.9,10.0.0.7,UDP,benign
EOF

# 3️⃣ Install dependencies (ignore warning)
pip install flask pandas scikit-learn joblib requests --break-system-packages
# 4️⃣ Create model training script
cat <<'EOF' > model_training.py
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import LabelEncoder
import joblib

data = pd.read_csv('data/alerts.csv')

le = LabelEncoder()
data['protocol'] = le.fit_transform(data['protocol'])
data['severity'] = data['severity'].map({'low':0, 'medium':1, 'high':2})
X = data[['severity', 'protocol']]
y = data['label'].map({'benign':0, 'malicious':1})

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2)
model = RandomForestClassifier(n_estimators=100)
model.fit(X_train, y_train)

print(f"Model Accuracy: {model.score(X_test, y_test)*100:.2f}%")
joblib.dump(model, 'soar_model.pkl')
print("✅ Model saved as soar_model.pkl")
EOF

# 5️⃣ Create automated response script
cat <<'EOF' > soar_actions.py
import os

def respond_to_threat(alert):
    print(f"⚠️ Threat detected from {alert['source_ip']}")
    os.system(f"ufw deny from {alert['source_ip']}")
    print(f"🚫 Blocked {alert['source_ip']} using UFW")
EOF

# 6️⃣ Create Flask API
cat <<'EOF' > app.py
from flask import Flask, request, jsonify
import joblib
import pandas as pd
from soar_actions import respond_to_threat

app = Flask(__name__)
model = joblib.load('soar_model.pkl')

@app.route('/analyze', methods=['POST'])
def analyze_alert():
    data = request.json
    df = pd.DataFrame([data])
    df['severity'] = df['severity'].map({'low':0, 'medium':1, 'high':2})
    prediction = model.predict(df[['severity', 'protocol']])[0]

    if prediction == 1:
        respond_to_threat(data)
        return jsonify({"status":"malicious","action":"remediation triggered"})
    else:
        return jsonify({"status":"benign"})

if __name__ == '__main__':
    app.run(port=5000)
EOF

cat <<EOF > data/alerts.csv
alert_id,severity,source_ip,destination_ip,protocol,label
1,high,192.168.1.10,10.0.0.2,TCP,malicious
2,low,192.168.1.5,10.0.0.3,UDP,benign
3,medium,172.16.0.4,10.0.0.4,TCP,malicious
4,low,192.168.1.9,10.0.0.7,UDP,benign
EOF

pip install flask pandas scikit-learn joblib requests --break-system-packages
pip install numpy==1.26.4 --force-reinstall --break-system-packages
python3 -c "import numpy, pandas, sklearn; print('✅ NumPy',numpy.__version__,'| Pandas',pandas.__version__,'| scikit-learn',sklearn.__version__)"
apt install python3-venv -y        # one-time install of the venv module
v
python3 -m venv venv               # create a folder venv/ with its own Python
source venv/bin/activate
pip install flask pandas==2.2.3 numpy==1.26.4 scikit-learn joblib requests numexpr
python3 -c "import numpy, pandas, sklearn; print('✅', numpy.__version__, pandas.__version__, sklearn.__version__)"
python3 model_training.py
python3 app.py
deactivate
python3 app.py
source venv/bin/activate
python3 app.py
sudo lsof -i :5000
sudo kill -9 5672
sudo lsof -i :5000
python3 app.py
cat <<'EOF' > app.py
from flask import Flask, request, jsonify
import joblib
import pandas as pd
from soar_actions import respond_to_threat

app = Flask(__name__)
model = joblib.load('soar_model.pkl')
@app.route('/')
def home():
    return "🚀 SOAR ML API is Running — use POST /analyze to test alerts."
 
@app.route('/analyze', methods=['POST'])
def analyze_alert():
    data = request.json
    df = pd.DataFrame([data])
    df['severity'] = df['severity'].map({'low':0, 'medium':1, 'high':2})
    prediction = model.predict(df[['severity', 'protocol']])[0]

    if prediction == 1:
        respond_to_threat(data)
        return jsonify({"status":"malicious","action":"remediation triggered"})
    else:
        return jsonify({"status":"benign"})

if __name__ == '__main__':
    app.run(port=5000)

EOF

python3 app.py
cd ~/soar_ml_project
git init
git add .
git commit -m "Initial commit - Autonomous SOAR + ML Triage System"
git remote add origin https://github.com/blacklatch-cybersecurity/soar-ml-triage-system.git
git branch -M main
git push -u origin main
echo "venv/" > .gitignore
git add .gitignore
git commit -m "Ignore virtual environment"
git push
clear
exit
cd ~/soar_ml_project
curl -X POST http://127.0.0.1:5000/analyze -H "Content-Type: application/json" -d '{"severity":"high","protocol":1,"source_ip":"192.168.1.10","destination_ip":"10.0.0.2"}'
app.py
clear
exit
ls
ps aux | grep log_generator
sudo kill -9 12345
ps aux | grep log_generator
v
nano quick_start.sh
mkdir ~/soc_lab_automation && cd ~/soc_lab_automation
cat <<EOF > docker-compose.yml
version: '3.8'
services:
  elasticsearch:
    image: docker.elastic.co/elasticsearch/elasticsearch:8.9.0
    container_name: elasticsearch
    environment:
      - discovery.type=single-node
      - ES_JAVA_OPTS=-Xms1g -Xmx1g
    ports:
      - "9200:9200"
    volumes:
      - esdata:/usr/share/elasticsearch/data

  kibana:
    image: docker.elastic.co/kibana/kibana:8.9.0
    container_name: kibana
    ports:
      - "5601:5601"
    environment:
      - ELASTICSEARCH_HOSTS=http://elasticsearch:9200

  logstash:
    image: docker.elastic.co/logstash/logstash:8.9.0
    container_name: logstash
    ports:
      - "5044:5044"
      - "9600:9600"
    volumes:
      - ./logstash.conf:/usr/share/logstash/pipeline/logstash.conf
    depends_on:
      - elasticsearch
volumes:
  esdata:
EOF

cat <<EOF > logstash.conf
input {
  file {
    path => "/logs/*.log"
    start_position => "beginning"
  }
}

output {
  elasticsearch {
    hosts => ["http://elasticsearch:9200"]
    index => "soc-logs-%{+YYYY.MM.dd}"
  }
  stdout { codec => rubydebug }
}
EOF

cat <<'EOF' > log_generator.py
import time, random, os
events = [
    "Brute Force attempt detected from 192.168.1.101",
    "Suspicious login from external IP 203.0.113.5",
    "Port scanning detected on 10.0.0.5",
    "User privilege escalation attempt",
    "Malware hash found in /usr/bin/temp"
]

if not os.path.exists("logs"): os.mkdir("logs")

while True:
    with open("logs/events.log", "a") as f:
        log = f"[ALERT] {time.ctime()} - {random.choice(events)}\n"
        f.write(log)
        print(log.strip())
    time.sleep(5)
EOF

cat <<'EOF' > collector.py
import os, time, shutil
src = "./logs"
dest = "/logs"

while True:
    for file in os.listdir(src):
        shutil.copy(os.path.join(src, file), dest)
    print("🧩 Logs forwarded to ELK pipeline...")
    time.sleep(10)
EOF

cat <<'EOF' > setup.sh
#!/bin/bash
echo "🚀 Starting SOC Lab Setup..."

sudo apt update -y
sudo apt install docker.io docker-compose -y

mkdir -p logs
sudo docker-compose up -d

echo "✅ ELK Stack is running!"
echo "🌐 Visit Kibana: http://localhost:5601"
echo "📦 Generating logs..."
python3 log_generator.py &
EOF

chmod +x setup.sh
bash setup.sh
mkdir -p ~/soc_lab_automation
cd ~/soc_lab_automation
cat > docker-compose.yml <<'YML'
version: '3.8'
services:
  elasticsearch:
    image: docker.elastic.co/elasticsearch/elasticsearch:8.9.0
    container_name: elasticsearch
    environment:
      - discovery.type=single-node
      - ES_JAVA_OPTS=-Xms1g -Xmx1g
    ports:
      - "9200:9200"
    volumes:
      - esdata:/usr/share/elasticsearch/data

  kibana:
    image: docker.elastic.co/kibana/kibana:8.9.0
    container_name: kibana
    ports:
      - "5601:5601"
    environment:
      - ELASTICSEARCH_HOSTS=http://elasticsearch:9200
    depends_on:
      - elasticsearch

  logstash:
    image: docker.elastic.co/logstash/logstash:8.9.0
    container_name: logstash
    ports:
      - "5000:5000"   # TCP/UDP replay endpoint (Logstash listens)
      - "9600:9600"
    volumes:
      - ./logstash.conf:/usr/share/logstash/pipeline/logstash.conf:ro
      - ./logs:/logs
    depends_on:
      - elasticsearch

volumes:
  esdata:
YML

cat > logstash.conf <<'CONF'
input {
  file {
    path => "/logs/*.log"
    start_position => "beginning"
    sincedb_path => "/usr/share/logstash/data/sincedb"
  }

  tcp {
    port => 5000
    codec => plain { charset => "UTF-8" }
  }

  udp {
    port => 5000
    codec => plain { charset => "UTF-8" }
  }
}

filter {
  # Try to parse JSON logs
  if [message] =~ /^\s*\{/ {
    json {
      source => "message"
      target => "json_parsed"
      skip_on_invalid_json => true
    }
  }

  # Grok common apache combined lines
  if [message] =~ /HTTP\/1\.[01]"/ {
    grok {
      match => { "message" => "%{COMBINEDAPACHELOG}" }
      overwrite => ["message"]
    }
  }

  # Very simple timestamp parsing fallback
  date {
    match => [ "timestamp", "ISO8601", "yyyy-MM-dd'T'HH:mm:ssZ" ]
    target => "@timestamp"
    ignore_failure => true
  }
}

output {
  elasticsearch {
    hosts => ["http://elasticsearch:9200"]
    index => "soc-logs-%{+YYYY.MM.dd}"
  }
  stdout { codec => rubydebug }
}
CONF

cat > gen_50_logs_once.py <<'PY'
#!/usr/bin/env python3
import random, os
from datetime import datetime, timezone

if not os.path.exists("logs"): os.makedirs("logs")

usernames = ["admin","root","student","svc_backup","john","alice","svc_monitor","guest","devops","oracle"]
results = ["SUCCESS","FAILURE","LOCKED","PASSWORD_EXPIRED"]
events = ["SSH login","RDP login","Web UI login","FTP login","Sudo attempt","DB connection","API token use","Invalid credentials","Privilege escalation attempt","Password change"]
suspicious = ["SQLi attempt","XSS payload","brute-force","cmd-injection","LFI attempt"]

def random_ip(range_choice=None):
    if range_choice == "private":
        return "{}.{}.{}.{}".format(10, random.randint(0,255), random.randint(0,255), random.randint(1,254))
    if range_choice == "india":
        return "103.21.{}.{}".format(random.randint(0,255), random.randint(1,254))
    return "{}.{}.{}.{}".format(random.randint(1,223), random.randint(0,255), random.randint(0,255), random.randint(1,254))

out=[]
for i in range(50):
    ts = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    ip = random_ip(range_choice=None)
    user = random.choice(usernames)
    event = random.choice(events)
    res = random.choices(results, weights=(30,55,5,10), k=1)[0]
    sus = "" if random.random() > 0.2 else (" | SUSPICIOUS=" + random.choice(suspicious))
    line = f'{ts} | SRC={ip} | USER={user} | EVENT="{event}" | RESULT={res}{sus}'
    out.append(line)

with open("logs/events.log","a") as f:
    for l in out:
        print(l)
        f.write(l + "\n")
print("\\n✅ 50 generic fake logs appended to logs/events.log")
PY

chmod +x gen_50_logs_once.py
cat > gen_50_logs_stream.py <<'PY'
#!/usr/bin/env python3
import random, os, time
from datetime import datetime, timezone

if not os.path.exists("logs"): os.makedirs("logs")

countries = [("IN","India"),("US","United States"),("CN","China"),("RU","Russia"),("BR","Brazil")]
usernames = ["admin","root","john","alice","svc_monitor","devops","guest","oracle","sys","auditor"]
events = ["SSH login","Failed sudo","Web UI login","API access","FTP login","DB auth","LDAP bind","Token use"]
suspicious = ["brute-force","SQLi","XSS","cmd-inject","port-scan"]

def rand_ip_by_country(country_code):
    if country_code == "IN":
        return f"103.21.{random.randint(0,255)}.{random.randint(1,254)}"
    if country_code == "US":
        return f"34.{random.randint(0,255)}.{random.randint(0,255)}.{random.randint(1,254)}"
    return f"{random.randint(1,223)}.{random.randint(0,255)}.{random.randint(0,255)}.{random.randint(1,254)}"

for i in range(50):
    ts = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    cc, cname = random.choice(countries)
    ip = rand_ip_by_country(cc)
    user = random.choice(usernames)
    event = random.choice(events)
    res = random.choices(["SUCCESS","FAILURE"], weights=(30,70))[0]
    geo = f'GEO={{"country":"{cname}","country_code":"{cc}"}}'
    suspicious_tag = "" if random.random() > 0.25 else (" | SUSPICIOUS=" + random.choice(suspicious))
    line = f'{ts} | SRC={ip} | USER={user} | EVENT="{event}" | RESULT={res} | {geo}{suspicious_tag}'
    with open("logs/events_stream.log","a") as f:
        f.write(line + "\\n")
    print(line)
    time.sleep(0.3)
print("\\n✅ 50 streamed logs with geo fields written to logs/events_stream.log")
PY

chmod +x gen_50_logs_stream.py
cat > gen_50_syslog.py <<'PY'
#!/usr/bin/env python3
import random, os
from datetime import datetime

if not os.path.exists("logs"): os.makedirs("logs")

hosts = ["web1","db1","auth1","proxy","kali-lab","metasploitable"]
procs = ["ssh","sudo","apache","kernel","sshd","login"]
messages = ["Accepted password for","Failed password for","session opened for user","invalid user","PAM authentication error","connection closed"]

with open("logs/syslog.log","a") as f:
    for i in range(50):
        ts = datetime.utcnow().strftime("%b %d %H:%M:%S")
        host = random.choice(hosts)
        proc = random.choice(procs)
        ip = f"{random.randint(1,223)}.{random.randint(0,255)}.{random.randint(0,255)}.{random.randint(1,254)}"
        msg = random.choice(messages)
        user = random.choice(["root","admin","john","guest","svc"])
        line = f"<34>1 {datetime.utcnow().isoformat()}Z {host} {proc} - - - {msg} {user} from {ip}"
        print(line)
        f.write(line + "\\n")
print("\\n✅ 50 syslog lines appended to logs/syslog.log")
PY

chmod +x gen_50_syslog.py
cat > gen_50_apache.py <<'PY'
#!/usr/bin/env python3
import random, os
from datetime import datetime

if not os.path.exists("logs"): os.makedirs("logs")

hosts = ["203.0.113.10","198.51.100.23","34.22.199.5","192.0.2.45"]
users = ["-","john","alice","guest","admin"]
paths = ["/login","/admin","/index.html","/api/v1/auth","/search?q=test"]
agents = ["Mozilla/5.0","curl/7.68.0","python-requests/2.31.0","wget/1.20.3"]

with open("logs/apache_access.log","a") as f:
    for i in range(50):
        ip = random.choice(hosts)
        user = random.choice(users)
        ts = datetime.utcnow().strftime("%d/%b/%Y:%H:%M:%S +0000")
        method = random.choice(["GET","POST"])
        path = random.choice(paths)
        status = random.choices([200,301,401,403,404,500], weights=(60,5,10,5,15,5))[0]
        size = random.randint(100,5000)
        agent = random.choice(agents)
        line = f'{ip} - {user} [{ts}] "{method} {path} HTTP/1.1" {status} {size} "-" "{agent}"'
        print(line)
        f.write(line + "\\n")
print("\\n✅ 50 Apache combined log lines appended to logs/apache_access.log")
PY

chmod +x gen_50_apache.py
[200~cat > gen_50_json.py <<'PY'
#!/usr/bin/env python3
import random, os, json
from datetime import datetime, timezone

if not os.path.exists("logs"): os.makedirs("logs")

users = ["admin","root","svc_monitor","john","alice","devops","guest","oracle","audit"]
events = ["ssh","login","api.key","db.auth","file.upload","command.exec"]
suspicious = ["brute-force","sql-injection","xss","malware-detected","port-scan"]

def rand_ip():
    return "{}.{}.{}.{}".format(random.randint(1,223), random.randint(0,255), random.randint(0,255), random.randint(1,254))

with open("logs/json_events.log","a") as f:
    for i in range(50):
        rec = {
            "@timestamp": datetime.now(timezone.utc).isoformat(),
            "src_ip": rand_ip(),
            "user": random.choice(users),
            "event": random.choice(events),
            "result": random.choices(["success","failure"], weights=(30,70))[0],
            "suspicious": random.random() < 0.25,
            "geo": {"country": random.choice(["India","US","UK","CN","RU"]), "lat": round(random.uniform(-90,90),4), "lon": round(random.uniform(-180,180),4)}
        }
        line = json.dumps(rec)
        print(line)
        f.write(line + "\\n")
print("\\n✅ 50 JSON structured logs appended to logs/json_events.log")
PY

chmod +x gen_50_json.py
~clear
clear
cat > docker-compose.yml <<'YML'
version: '3.8'
services:
  elasticsearch:
    image: docker.elastic.co/elasticsearch/elasticsearch:8.9.0
    container_name: elasticsearch
    environment:
      - discovery.type=single-node
      - ES_JAVA_OPTS=-Xms1g -Xmx1g
    ports:
      - "9200:9200"
    volumes:
      - esdata:/usr/share/elasticsearch/data

  kibana:
    image: docker.elastic.co/kibana/kibana:8.9.0
    container_name: kibana
    ports:
      - "5601:5601"
    environment:
      - ELASTICSEARCH_HOSTS=http://elasticsearch:9200
    depends_on:
      - elasticsearch

  logstash:
    image: docker.elastic.co/logstash/logstash:8.9.0
    container_name: logstash
    ports:
      - "5000:5000"   # TCP/UDP replay endpoint (Logstash listens)
      - "9600:9600"
    volumes:
      - ./logstash.conf:/usr/share/logstash/pipeline/logstash.conf:ro
      - ./logs:/logs
    depends_on:
      - elasticsearch

volumes:
  esdata:
YML

cat > logstash.conf <<'CONF'
input {
  file {
    path => "/logs/*.log"
    start_position => "beginning"
    sincedb_path => "/usr/share/logstash/data/sincedb"
  }

  tcp {
    port => 5000
    codec => plain { charset => "UTF-8" }
  }

  udp {
    port => 5000
    codec => plain { charset => "UTF-8" }
  }
}

filter {
  # Try to parse JSON logs
  if [message] =~ /^\s*\{/ {
    json {
      source => "message"
      target => "json_parsed"
      skip_on_invalid_json => true
    }
  }

  # Grok common apache combined lines
  if [message] =~ /HTTP\/1\.[01]"/ {
    grok {
      match => { "message" => "%{COMBINEDAPACHELOG}" }
      overwrite => ["message"]
    }
  }

  # Very simple timestamp parsing fallback
  date {
    match => [ "timestamp", "ISO8601", "yyyy-MM-dd'T'HH:mm:ssZ" ]
    target => "@timestamp"
    ignore_failure => true
  }
}

output {
  elasticsearch {
    hosts => ["http://elasticsearch:9200"]
    index => "soc-logs-%{+YYYY.MM.dd}"
  }
  stdout { codec => rubydebug }
}
CONF

cat > gen_50_logs_once.py <<'PY'
#!/usr/bin/env python3
import random, os
from datetime import datetime, timezone

if not os.path.exists("logs"): os.makedirs("logs")

usernames = ["admin","root","student","svc_backup","john","alice","svc_monitor","guest","devops","oracle"]
results = ["SUCCESS","FAILURE","LOCKED","PASSWORD_EXPIRED"]
events = ["SSH login","RDP login","Web UI login","FTP login","Sudo attempt","DB connection","API token use","Invalid credentials","Privilege escalation attempt","Password change"]
suspicious = ["SQLi attempt","XSS payload","brute-force","cmd-injection","LFI attempt"]

def random_ip(range_choice=None):
    if range_choice == "private":
        return "{}.{}.{}.{}".format(10, random.randint(0,255), random.randint(0,255), random.randint(1,254))
    if range_choice == "india":
        return "103.21.{}.{}".format(random.randint(0,255), random.randint(1,254))
    return "{}.{}.{}.{}".format(random.randint(1,223), random.randint(0,255), random.randint(0,255), random.randint(1,254))

out=[]
for i in range(50):
    ts = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    ip = random_ip(range_choice=None)
    user = random.choice(usernames)
    event = random.choice(events)
    res = random.choices(results, weights=(30,55,5,10), k=1)[0]
    sus = "" if random.random() > 0.2 else (" | SUSPICIOUS=" + random.choice(suspicious))
    line = f'{ts} | SRC={ip} | USER={user} | EVENT="{event}" | RESULT={res}{sus}'
    out.append(line)

with open("logs/events.log","a") as f:
    for l in out:
        print(l)
        f.write(l + "\n")
print("\\n✅ 50 generic fake logs appended to logs/events.log")
PY

chmod +x gen_50_logs_once.py
cat > gen_50_logs_stream.py <<'PY'
#!/usr/bin/env python3
import random, os, time
from datetime import datetime, timezone

if not os.path.exists("logs"): os.makedirs("logs")

countries = [("IN","India"),("US","United States"),("CN","China"),("RU","Russia"),("BR","Brazil")]
usernames = ["admin","root","john","alice","svc_monitor","devops","guest","oracle","sys","auditor"]
events = ["SSH login","Failed sudo","Web UI login","API access","FTP login","DB auth","LDAP bind","Token use"]
suspicious = ["brute-force","SQLi","XSS","cmd-inject","port-scan"]

def rand_ip_by_country(country_code):
    if country_code == "IN":
        return f"103.21.{random.randint(0,255)}.{random.randint(1,254)}"
    if country_code == "US":
        return f"34.{random.randint(0,255)}.{random.randint(0,255)}.{random.randint(1,254)}"
    return f"{random.randint(1,223)}.{random.randint(0,255)}.{random.randint(0,255)}.{random.randint(1,254)}"

for i in range(50):
    ts = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    cc, cname = random.choice(countries)
    ip = rand_ip_by_country(cc)
    user = random.choice(usernames)
    event = random.choice(events)
    res = random.choices(["SUCCESS","FAILURE"], weights=(30,70))[0]
    geo = f'GEO={{"country":"{cname}","country_code":"{cc}"}}'
    suspicious_tag = "" if random.random() > 0.25 else (" | SUSPICIOUS=" + random.choice(suspicious))
    line = f'{ts} | SRC={ip} | USER={user} | EVENT="{event}" | RESULT={res} | {geo}{suspicious_tag}'
    with open("logs/events_stream.log","a") as f:
        f.write(line + "\\n")
    print(line)
    time.sleep(0.3)
print("\\n✅ 50 streamed logs with geo fields written to logs/events_stream.log")
PY

chmod +x gen_50_logs_stream.py
cat > gen_50_syslog.py <<'PY'
#!/usr/bin/env python3
import random, os
from datetime import datetime

if not os.path.exists("logs"): os.makedirs("logs")

hosts = ["web1","db1","auth1","proxy","kali-lab","metasploitable"]
procs = ["ssh","sudo","apache","kernel","sshd","login"]
messages = ["Accepted password for","Failed password for","session opened for user","invalid user","PAM authentication error","connection closed"]

with open("logs/syslog.log","a") as f:
    for i in range(50):
        ts = datetime.utcnow().strftime("%b %d %H:%M:%S")
        host = random.choice(hosts)
        proc = random.choice(procs)
        ip = f"{random.randint(1,223)}.{random.randint(0,255)}.{random.randint(0,255)}.{random.randint(1,254)}"
        msg = random.choice(messages)
        user = random.choice(["root","admin","john","guest","svc"])
        line = f"<34>1 {datetime.utcnow().isoformat()}Z {host} {proc} - - - {msg} {user} from {ip}"
        print(line)
        f.write(line + "\\n")
print("\\n✅ 50 syslog lines appended to logs/syslog.log")
PY

chmod +x gen_50_syslog.py
cat > gen_50_apache.py <<'PY'
#!/usr/bin/env python3
import random, os
from datetime import datetime

if not os.path.exists("logs"): os.makedirs("logs")

hosts = ["203.0.113.10","198.51.100.23","34.22.199.5","192.0.2.45"]
users = ["-","john","alice","guest","admin"]
paths = ["/login","/admin","/index.html","/api/v1/auth","/search?q=test"]
agents = ["Mozilla/5.0","curl/7.68.0","python-requests/2.31.0","wget/1.20.3"]

with open("logs/apache_access.log","a") as f:
    for i in range(50):
        ip = random.choice(hosts)
        user = random.choice(users)
        ts = datetime.utcnow().strftime("%d/%b/%Y:%H:%M:%S +0000")
        method = random.choice(["GET","POST"])
        path = random.choice(paths)
        status = random.choices([200,301,401,403,404,500], weights=(60,5,10,5,15,5))[0]
        size = random.randint(100,5000)
        agent = random.choice(agents)
        line = f'{ip} - {user} [{ts}] "{method} {path} HTTP/1.1" {status} {size} "-" "{agent}"'
        print(line)
        f.write(line + "\\n")
print("\\n✅ 50 Apache combined log lines appended to logs/apache_access.log")
PY

chmod +x gen_50_apache.py
cat > gen_50_json.py <<'PY'
#!/usr/bin/env python3
import random, os, json
from datetime import datetime, timezone

if not os.path.exists("logs"): os.makedirs("logs")

users = ["admin","root","svc_monitor","john","alice","devops","guest","oracle","audit"]
events = ["ssh","login","api.key","db.auth","file.upload","command.exec"]
suspicious = ["brute-force","sql-injection","xss","malware-detected","port-scan"]

def rand_ip():
    return "{}.{}.{}.{}".format(random.randint(1,223), random.randint(0,255), random.randint(0,255), random.randint(1,254))

with open("logs/json_events.log","a") as f:
    for i in range(50):
        rec = {
            "@timestamp": datetime.now(timezone.utc).isoformat(),
            "src_ip": rand_ip(),
            "user": random.choice(users),
            "event": random.choice(events),
            "result": random.choices(["success","failure"], weights=(30,70))[0],
            "suspicious": random.random() < 0.25,
            "geo": {"country": random.choice(["India","US","UK","CN","RU"]), "lat": round(random.uniform(-90,90),4), "lon": round(random.uniform(-180,180),4)}
        }
        line = json.dumps(rec)
        print(line)
        f.write(line + "\\n")
print("\\n✅ 50 JSON structured logs appended to logs/json_events.log")
PY

chmod +x gen_50_json.py
cat > replay_tcp.py <<'PY'
#!/usr/bin/env python3
import socket, time, sys

if len(sys.argv) < 2:
    print("Usage: python3 replay_tcp.py logs/file.log [delay_seconds]")
    sys.exit(1)

file_path = sys.argv[1]
delay = float(sys.argv[2]) if len(sys.argv) >= 3 else 0.1

HOST='127.0.0.1'
PORT=5000

with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
    try:
        s.connect((HOST, PORT))
    except Exception as e:
        print("Could not connect to", HOST, PORT, ":", e)
        sys.exit(1)
    with open(file_path,'r') as f:
        for line in f:
            s.sendall(line.encode('utf-8'))
            time.sleep(delay)
print("\\n✅ Finished TCP replay of", file_path)
PY

chmod +x replay_tcp.py
cat > replay_udp.sh <<'SH'
#!/usr/bin/env bash
if [ -z "$1" ]; then
  echo "Usage: ./replay_udp.sh logs/file.log [host] [port]"
  exit 1
fi
FILE=$1
HOST=${2:-127.0.0.1}
PORT=${3:-5000}
while IFS= read -r line; do
  printf "%s\n" "$line" | nc -u -w1 $HOST $PORT
  sleep 0.05
done < "$FILE"
echo
echo "✅ UDP replay completed: $FILE -> $HOST:$PORT"
SH

chmod +x replay_udp.sh
cat > quick_start.sh <<'SH'
#!/usr/bin/env bash
set -e
echo "Starting ELK via docker-compose..."
docker-compose up -d
echo "Waiting 10s for containers to initialize..."
sleep 10
echo "Creating logs dir..."
mkdir -p logs
echo "Launching JSON log generator (background, 50 entries)..."
python3 gen_50_json.py &
echo "Launching syslog generator (background, 50 entries)..."
python3 gen_50_syslog.py &
echo "Done. Visit Kibana: http://localhost:5601 (give ES/Kibana ~30s to index)."
SH

chmod +x quick_start.sh
cd ~/soc_lab_automation
docker-compose up -d
python3 gen_50_logs_once.py 
python3 gen_50_logs_stream.py
python3 gen_50_syslog.py
python3 gen_50_apache.py
python3 gen_50_json.py
ls -lah logs
python3 replay_tcp.py logs/json_events.log 0.05
./replay_udp.sh logs/apache_access.log 127.0.0.1 5000
docker logs -f logstash
docker exec -it elasticsearch /usr/share/elasticsearch/bin/elasticsearch-create-enrollment-token -s kibana
bin/kibana-verification-code
docker ps
docker exec -it kibana /usr/share/kibana/bin/kibana-verification-code
# create the file
cat <<'EOF' > ~/soc_lab_automation/elastic_creds.sh
#!/usr/bin/env bash
# =============================================
# ELK Auto Credential + Token Generator Script
# For Docker-based SOC Lab Setup
# =============================================

echo "🚀 Starting Elastic Credential & Token Manager..."

# Check if elasticsearch container is running
ES_CONTAINER=$(docker ps --filter "name=elasticsearch" --format "{{.Names}}")

if [ -z "$ES_CONTAINER" ]; then
  echo "❌ Elasticsearch container not running!"
  echo "💡 Start it first with: docker-compose up -d"
  exit 1
fi

echo "✅ Elasticsearch container detected: $ES_CONTAINER"
echo

# 1️⃣ Reset the elastic superuser password (safe & quick)
echo "🔐 Resetting elastic superuser password..."
NEW_PASS=$(docker exec -it $ES_CONTAINER /usr/share/elasticsearch/bin/elasticsearch-reset-password -u elastic -b | grep "New value" | awk '{print $NF}' | tr -d '\r')

if [ -z "$NEW_PASS" ]; then
  echo "❌ Failed to get password automatically. Check container logs."
  exit 1
fi
echo "✅ New elastic password: $NEW_PASS"
echo

# 2️⃣ Generate a Kibana enrollment token
echo "🪪 Generating Kibana enrollment token..."
KIBANA_TOKEN=$(docker exec -it $ES_CONTAINER /usr/share/elasticsearch/bin/elasticsearch-create-enrollment-token -s kibana | tr -d '\r')

if [ -z "$KIBANA_TOKEN" ]; then
  echo "⚠️ Could not generate Kibana token — check Elasticsearch status."
else
  echo "✅ Kibana enrollment token:"
  echo "$KIBANA_TOKEN"
fi
echo

# 3️⃣ Generate an Elastic Agent (Fleet) enrollment token
echo "🛰️ Generating Elastic Agent enrollment token..."
AGENT_TOKEN=$(docker exec -it $ES_CONTAINER /usr/share/elasticsearch/bin/elasticsearch-create-enrollment-token -s agent | tr -d '\r')

if [ -z "$AGENT_TOKEN" ]; then
  echo "⚠️ Could not generate Agent token — check Fleet status later."
else
  echo "✅ Elastic Agent (Fleet) enrollment token:"
  echo "$AGENT_TOKEN"
fi
echo

echo "🎯 DONE! Use these values in Kibana login/setup."
echo "-----------------------------------------------"
echo "🔑 Username: elastic"
echo "🔑 Password: $NEW_PASS"
echo
echo "🪪 Kibana Enrollment Token:"
echo "$KIBANA_TOKEN"
echo
echo "🛰️ Agent Enrollment Token:"
echo "$AGENT_TOKEN"
echo
echo "💻 Kibana URL: http://localhost:5601"
echo "-----------------------------------------------"
EOF

# make executable
chmod +x ~/soc_lab_automation/elastic_creds.sh
cat <<'EOF' > ~/soc_lab_automation/elastic_creds.sh
#!/usr/bin/env bash
# =============================================
# ELK Auto Credential + Token Generator Script
# For Docker-based SOC Lab Setup
# =============================================

echo "🚀 Starting Elastic Credential & Token Manager..."

# Check if elasticsearch container is running
ES_CONTAINER=$(docker ps --filter "name=elasticsearch" --format "{{.Names}}")

if [ -z "$ES_CONTAINER" ]; then
  echo "❌ Elasticsearch container not running!"
  echo "💡 Start it first with: docker-compose up -d"
  exit 1
fi

echo "✅ Elasticsearch container detected: $ES_CONTAINER"
echo

# 1️⃣ Reset the elastic superuser password (safe & quick)
echo "🔐 Resetting elastic superuser password..."
NEW_PASS=$(docker exec -it $ES_CONTAINER /usr/share/elasticsearch/bin/elasticsearch-reset-password -u elastic -b | grep "New value" | awk '{print $NF}' | tr -d '\r')

if [ -z "$NEW_PASS" ]; then
  echo "❌ Failed to get password automatically. Check container logs."
  exit 1
fi
echo "✅ New elastic password: $NEW_PASS"
echo

# 2️⃣ Generate a Kibana enrollment token
echo "🪪 Generating Kibana enrollment token..."
KIBANA_TOKEN=$(docker exec -it $ES_CONTAINER /usr/share/elasticsearch/bin/elasticsearch-create-enrollment-token -s kibana | tr -d '\r')

if [ -z "$KIBANA_TOKEN" ]; then
  echo "⚠️ Could not generate Kibana token — check Elasticsearch status."
else
  echo "✅ Kibana enrollment token:"
  echo "$KIBANA_TOKEN"
fi
echo

# 3️⃣ Generate an Elastic Agent (Fleet) enrollment token
echo "🛰️ Generating Elastic Agent enrollment token..."
AGENT_TOKEN=$(docker exec -it $ES_CONTAINER /usr/share/elasticsearch/bin/elasticsearch-create-enrollment-token -s agent | tr -d '\r')

if [ -z "$AGENT_TOKEN" ]; then
  echo "⚠️ Could not generate Agent token — check Fleet status later."
else
  echo "✅ Elastic Agent (Fleet) enrollment token:"
  echo "$AGENT_TOKEN"
fi
echo

echo "🎯 DONE! Use these values in Kibana login/setup."
echo "-----------------------------------------------"
echo "🔑 Username: elastic"
echo "🔑 Password: $NEW_PASS"
echo
echo "🪪 Kibana Enrollment Token:"
echo "$KIBANA_TOKEN"
echo
echo "🛰️ Agent Enrollment Token:"
echo "$AGENT_TOKEN"
echo
echo "💻 Kibana URL: http://localhost:5601"
echo "-----------------------------------------------"
EOF

chmod +x ~/soc_lab_automation/elastic_creds.sh
cd ~/soc_lab_automation
./elastic_creds.sh
docker exec -it kibana /bin/bash
./elastic_creds.sh
python3 log_generator.py &
sudo kill 7843 7890
ls
sudo bash -c 'cat > /etc/apt/sources.list.d/parrot.list <<EOF
deb https://deb.parrot.sh/parrot lory main contrib non-free non-free-firmware
deb https://deb.parrot.sh/parrot lory-security main contrib non-free non-free-firmware
deb https://deb.parrot.sh/parrot lory-backports main contrib non-free non-free-firmware
EOF'
sudo apt update
[200~sudo apt install parrot-tools-full parrot-security lightdm -y
~sudo apt install parrot-tools-full parrot-security lightdm -y
sudo apt install parrot-tools-full parrot-security lightdm -y
sudo nano /etc/apt/sources.list.d/parrot.list
sudo apt update
apt search parrot | grep -E "desktop|interface|tools"
sudo apt install -y parrot-desktop-xfce parrot-menu parrot-wallpapers parrot-tools-full lightdm
sudo apt --fix-broken install -y
sudo dpkg --configure -a
sudo apt clean
sudo apt autoremove -y
sudo apt install -y light-locker
sudo apt install -y equivs
sudo equvis-control xfec4-screensaver
sudo equivs-control xfec4-screensaver
nano xfce4-screensaver
sudo apt install -y equivs
[200~equivs-control xfce4-screensaver
~equivs-control xfce4-screensaver
equivs-control xfce4-screensaver
nano xfce4-screensaver
equivs-build xfce4-screensaver
sudo dpkg -i xfce4-screensaver_1.0_all.deb
Selecting previously unselected package xfce4-screensaver.
sudo apt install -y parrot-desktop-xfce
sudo systemctl enable lightdm
sudo reboot
pkill -u blacklatchcybersecurity || true
pkill -u blacklatchcybersecurity || true
ls
/home/blacklatch.bak-2025-11-05-1234/
ls /home
grep blacklatch /etc/passwd
sudo useradd -m -d /home/blacklatch -s /bin/bash blacklatch
sudo passwd blacklatch
sudo useradd -m -d /home/blacklatch -s /bin/bash blacklatch
sudo passwd blacklatch
sudo useradd -m -d /home/blacklatch -s /bin/bash -g blacklatch blacklatch
sudo passwd blacklatch
sudo usermod -aG sudo,adm,cdrom,dip,plugdev,lpadmin,netdev blacklatch
sudo chown -R blacklatch:blacklatch /home/blacklatch
su - blacklatch
sudo apt update && sudo apt upgrade -y
sudo apt install python3 python3-pip python3-venv git -y
sudo apt install build-essential -y
mkdir -p ~/cyber-projects/web-vuln-scanner
cd ~/cyber-projects/web-vuln-scanner
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install requests beautifulsoup4 flask validators
mkdir -p scanner webapp/templates webapp/static
touch scanner/__init__.py scanner/scanner.py webapp/app.py webapp/templates/index.html webapp/templates/results.html requirements.txt README.md
python webapp/app.py
pip show flask
python3 webapp/app.py
nano scanner/scanner.py
nano webapp/app.py
nano webapp/templates/index.html
nano webapp/templates/results.html
nano requirements.txt
source venv/bin/activate
python webapp/app.py
deactivate
nano scanner/scanner.py
nano requirements.txt
source venv/bin/activate
python webapp/app.py
deactivate
[200~cd ~/cyber-projects/web-vuln-scanner
cd ~/cyber-projects/web-vuln-scanner
source venv/bin/activate
python -m webapp.app
exit
deactivate
exit
clear
exi
exit
nano ~/create_all_projects.sh
cd ~/cyber-projects/01-15_projects/01-web-scanner
mkdir ~/cyber-projects/01-15_projects/01-web-scanner
mkdir -p ~/cyber-projects/01-15_projects/01-web-scanner/scanner
mkdir -p ~/cyber-projects/01-15_projects/01-web-scanner/webapp/templates
cd ~/cyber-projects/01-15_projects/01-web-scanner
nano scanner/scanner.py
nano webapp/app.py
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip --install requests beautifulsoup4 flask validators
pip install requests beautifulsoup4 flask validators
sudo apt update && sudo apt install build-essential python3-dev -y
cd ~/cyber-projects/01-15_projects/01-web-scanner
source venv/bin/activate
python -m webapp.app
exit
cd ~/cyber-projects/web-vuln-scanner
source venv/bin/activate
python -m webapp.app
/last
cat ~/cyber-projects/web-vuln-scanner/webapp/last_results.json
./run.sh
deactivate
cd ~/cyber-projects/web-vuln-scanner
git init
git add.
git add .
git branch -M main
cd ~/cyber-projects
mv web-vuln-scanner ~/cyber-projects/01-web-vuln-scanner   # if needed
mkdir -p ~/cyber-projects/blacklatch-cyber-projects
cd ~/cyber-projects/blacklatch-cyber-projects
cp -r ~/cyber-projects/web-vuln-scanner ./01-web-vuln-scanner
git commit -m "Initial commit — Blacklatch Cyber Projects (Project 1: Web Vulnerability Scanner)"
git remote add origin https://github.com/blacklatch-cybersecurity/blacklatch-cyber-projects.git
git branch -M main
git push -u origin main
git pull origin main --rebase
git push -u origin main
git status
modified: somefile.py
cd ~/cyber-projects/blacklatch-cyber-projects
rm -rf .git
git init
git add .
git commit -m "Initial clean commit - Web Vulnerability Scanner"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main --force
exit
cd ~/cyber-projects/blacklatch-cyber-projects
git add .
git commit -m "Initial commit – Web Vulnerability Scanner Project"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main --force
v
git status
v
cd ~/cyber-projects/blacklatch-cyber-projects        # make sure you're in project root
git init                                             # ensure repo exists
git add .                                            # stage everything
git commit -m "Initial commit – Web Vulnerability Scanner"
v
git branch -M main                                   # rename master → main
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main --force
@k�Ȉzcts/web-vuln-scanner/* ~/cyber-projects/blacklatch-cyber-projects/
mv ~/cyber-projects/web-vuln-scanner/* ~/cyber-projects/blacklatch-cyber-projects/
exit
mv ~/cyber-projects/web-vuln-scanner/* ~/cyber-projects/blacklatch-cyber-projects/
cd ~
rm -rf ~/cyber-projects/blacklatch-cyber-projects/.git
cd ~/cyber-projects/blacklatch-cyber-projects
git init
git add .
git commit -m "Initial clean commit - Web Vulnerability Scanner Project"
mv ~/cyber-projects/web-vuln-scanner/* ~/cyber-projects/blacklatch-cyber-projects/
ls /home/blacklatch/cyber-projects
exit
cd /home/blacklatch/cyber-projects/blacklatch-cyber-projects
v
git init
git add .
git commit -m "Initial commit – Web Vulnerability Scanner Project"
git branch -M main
git remote remove origin 2>/dev/null
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main --force
git init
git add .
git commit -m "Initial commit – Web Vulnerability Scanner"
git branch -M main
git remote remove origin 2>/dev/null
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main --force
cd /home/blacklatch/cyber-projects/blacklatch-cyber-projects
la
ls
git status
git branch
git log --oneline
ls
[200~git add .
~
git add .
git commit -m "Initial commit – added Web Vulnerability Scanner project"
[200~git push -u origin main --force
~git push -u origin main --force
git push -u origin main --force
git branch
git branch -M main
git checkout -b main
git add .
git commit -m "Initial commit – Web Vulnerability Scanner"
git push -u origin main --force
cd /home/blacklatch/cyber-projects/blacklatch-cyber-projects
rm -rf .git
git init
git add .
git commit -m "Initial commit – Web Vulnerability Scanner project"
V
sudo cp -r /root/cyber-projects/01-web-vuln-scanner/* /home/blacklatch/cyber-projects/blacklatch-cyber-projects/
sudo chown -R blacklatch:blacklatch /home/blacklatch/cyber-projects
git add .
git commit -m "Initial commit – Web Vulnerability Scanner project"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git
git push -u origin main --force
exit
ping google.com -c 3
curl https://indyanet.com/
ps aux | grep monitor.py
sudo pkill -f monitor.py
sudo python3 /root/cyber-projects/personal-firewall/monitor.py
mkdir -p ~/cyber-projects/personal-firewall/app/templates
[200~cd ~/cyber-projects/personal-firewall
~
cd ~/cyber-projects/personal-firewall
python3 -m venv venv
pip install flask
nano firewall.py
nano app/app.py
nano app/templates/index.html
cd ~/cyber-projects/personal-firewall
source venv/bin/activate
sudo python3 app/app.py
cat > app/app.py <<'PY'

x
ec\xit
exit
EOF

cd ~/cyber-projects/personal-firewall
mkdir -p ~/cyber-projects/personal-firewall
cd ~/cyber-projects/personal-firewall
mkdir -p app/templates
cat > app/app.py <<'PY'
from flask import Flask, render_template, request
import subprocess

app = Flask(__name__, template_folder='templates')

def run_cmd(cmd):
    return subprocess.run(cmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True).stdout

@app.route('/')
def home():
    rules = run_cmd("sudo iptables -L --line-numbers")
    return render_template('index.html', rules=rules)

@app.route('/add', methods=['POST'])
def add_rule():
    port = request.form.get('port')
    direction = request.form.get('direction')
    chain = "INPUT" if direction == "in" else "OUTPUT"
    cmd = f"sudo iptables -A {chain} -p tcp --dport {port} -j DROP"
    out = run_cmd(cmd)
    return f"<pre>{out}</pre><a href='/'>Back</a>"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8081, debug=True)
PY

cat > app/templates/index.html <<'HTML'
<!doctype html>
<html><head><meta charset="utf-8"><title>Personal Firewall</title></head><body>
<h1>Personal Firewall Controller</h1>
<form action="/add" method="post">
  Direction:
  <select name="direction">
    <option value="in">IN</option>
    <option value="out">OUT</option>
  </select>
  Port: <input type="number" name="port" min="1" max="65535" required>
  <button type="submit">Block Port</button>
</form>
<h3>Active Rules:</h3>
<pre>{{ rules }}</pre>
</body></html>
HTML

pip install flask
sudo python3 app/app.py
cd ~/cyber-projects/personal-firewall
cat > run.sh <<'SH'
#!/usr/bin/env bash

echo "[ Blacklatch Firewall Controller ]"

# Create venv if missing
if [ ! -d "venv" ]; then
    echo "[+] Creating Python virtual environment..."
    python3 -m venv venv
fi

# Activate venv
source venv/bin/activate

# Install Flask (if missing)
pip install flask >/dev/null 2>&1

# Ensure app exists
if [ ! -f "app/app.py" ]; then
    echo "[!] app/app.py not found. Exiting."
    exit 1
fi

echo "[+] Starting firewall controller on http://127.0.0.1:8081"
echo "[+] NOTE: You must enter your password for iptables control."

# Run the Flask app
sudo python3 app/app.py
SH

chmod +x run.sh
./run.sh
deactivate
sudo iptables -L --line-numbers
nano app/app.py
./run.sh
cat > app/app.py <<'PY'
from flask import Flask, render_template, request, redirect
import subprocess
import datetime

app = Flask(__name__, template_folder='templates')

def run_cmd(cmd):
    result = subprocess.run(cmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    return result.stdout.strip()

def list_rules():
    # Only show DROP rules created by this tool
    output = run_cmd("sudo iptables -L --line-numbers -n")
    filtered = []
    for line in output.split("\n"):
        if "DROP" in line and ("tcp" in line or "udp" in line):
            filtered.append(line)
    return filtered

def add_rule(direction, port):
    chain = "INPUT" if direction == "in" else "OUTPUT"
    cmd = f"sudo iptables -I {chain} 1 -p tcp --dport {port} -j DROP"
    run_cmd(cmd)
    log_action(f"Added rule: {chain} DROP TCP port {port}")

def delete_rule(chain, num):
    cmd = f"sudo iptables -D {chain} {num}"
    run_cmd(cmd)
    log_action(f"Deleted rule: {chain} Line {num}")

def log_action(msg):
    with open("firewall.log", "a") as f:
        f.write(f"{datetime.datetime.now()} - {msg}\n")

@app.route("/")
def home():
    rules = list_rules()
    return render_template("index.html", rules=rules)

@app.route("/add", methods=["POST"])
def add_rule_route():
    direction = request.form.get("direction")
    port = request.form.get("port")
    add_rule(direction, port)
    return redirect("/")

@app.route("/delete", methods=["POST"])
def delete_rule_route():
    chain = request.form.get("chain")
    num = request.form.get("num")
    delete_rule(chain, num)
    return redirect("/")

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8081, debug=True)
PY

cat > app/templates/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>Blacklatch Personal Firewall</title>
    <style>
        body { font-family: Arial; background: #0f0f0f; color: #f5f5f5; }
        .container { width: 700px; margin: auto; margin-top: 40px; }
        .card { padding: 20px; background: #1a1a1a; border-radius: 10px; }
        .title { font-size: 26px; margin-bottom: 15px; color: #38bdf8; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { padding: 10px; border-bottom: 1px solid #333; }
        .drop { color: #ef4444; font-weight: bold; }
        .accept { color: #22c55e; font-weight: bold; }
        button { padding: 8px 16px; background: #2563eb; color: white; border: none; border-radius: 6px; cursor: pointer; }
        button:hover { background: #1d4ed8; }
        .delete-btn { background: #dc2626; }
    </style>
</head>
<body>
<div class="container">
    <div class="card">
        <div class="title">Blacklatch Firewall Controller</div>

        <form method="POST" action="/add">
            <label>Direction:</label>
            <select name="direction">
                <option value="in">INBOUND</option>
                <option value="out">OUTBOUND</option>
            </select>
            <label>Port:</label>
            <input type="number" name="port" required>
            <button type="submit">Block Port</button>
        </form>

        <hr style="margin:20px 0;border:1px solid #333;">

        <h3>Active Rules</h3>
        <table>
            <tr>
                <th>Chain</th>
                <th>Line</th>
                <th>Rule</th>
                <th>Action</th>
            </tr>
            {% for r in rules %}
            <tr>
                <td>{{ r.split()[0] }}</td>
                <td>{{ r.split()[1] }}</td>
                <td class="drop">{{ r }}</td>
                <td>
                    <form method="POST" action="/delete">
                        <input type="hidden" name="chain" value="{{ r.split()[0] }}">
                        <input type="hidden" name="num" value="{{ r.split()[1] }}">
                        <button class="delete-btn">Delete</button>
                    </form>
                </td>
            </tr>
            {% endfor %}
        </table>

    </div>
</div>
</body>
</html>
HTML

./run.sh
source ~/cyber-projects/personal-firewall/venv/bin/activate
pip install scapy reportlab
#!/usr/bin/env python3
# monitor.py -- simple scapy sniffer that writes JSON lines to traffic.log
import json, time
from scapy.all import sniff, IP, TCP, UDP
LOGFILE = "traffic.log"
def pkt_to_dict(pkt):
if __name__ == "__main__":;     print("Starting sniffer (press Ctrl-C to stop). Logging to", LOGFILE)
nano monitor.py
cd ~/cyber-projects/personal-firewall
sudo python3 monitor.py &
nano app/app.py
nano app/templates/monitor.html
nano app/templates/logs.html
cd ~/cyber-projects/personal-firewall
sudo python3 monitor.py &
ps aux | grep monitor.py
sudo pkill -f monitor.py
ps aux | grep monitor.py
rm -f traffic.log
touch traffic.log
sudo python3 monitor.py
curl https://indyanet.com
nano app/app.py
cat > app/app.py <<'PY'
from flask import Flask, render_template, request, redirect
import subprocess
import datetime

app = Flask(__name__, template_folder='templates')
LOGFILE = "firewall.log"

def run_cmd(cmd):
    return subprocess.run(cmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True).stdout.strip()

def log_action(msg):
    with open(LOGFILE, "a") as f:
        f.write(f"{datetime.datetime.now().isoformat()} - {msg}\n")

def list_rules():
    out = run_cmd("sudo iptables -L --line-numbers -n")
    rules = []
    for line in out.split("\n"):
        if "DROP" in line and ("tcp" in line or "udp" in line):
            rules.append(line)
    return rules

@app.route("/")
def home():
    return render_template("index.html", rules=list_rules())

@app.route("/add", methods=["POST"])
def add_rule():
    direction = request.form.get("direction")
    port = request.form.get("port")
    chain = "INPUT" if direction == "in" else "OUTPUT"
    run_cmd(f"sudo iptables -I {chain} 1 -p tcp --dport {port} -j DROP")
    log_action(f"DROP {chain} TCP {port}")
    return redirect("/")

@app.route("/delete", methods=["POST"])
def delete_rule():
    chain = request.form.get("chain")
    num = request.form.get("num")
    run_cmd(f"sudo iptables -D {chain} {num}")
    log_action(f"DELETE {chain} line {num}")
    return redirect("/")

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8081, debug=True)
PY

cat > app/templates/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Blacklatch Firewall Controller</title>
<style>
body { font-family: Arial; background: #0d1117; color: #e6edf3; }
.card { background: #161b22; width: 700px; margin: auto; margin-top: 40px; padding: 25px; border-radius: 12px; }
.table { width: 100%; border-collapse: collapse; margin-top: 20px; }
th, td { padding: 10px; border-bottom: 1px solid #30363d; }
.btn { background: #238636; padding: 8px 14px; border-radius: 6px; color: white; border: none; }
.btn-delete { background: #da3633; }
</style>
</head>
<body>
<div class="card">
<h2>Blacklatch Personal Firewall</h2>

<form method="POST" action="/add">
Direction:
<select name="direction">
<option value="in">INBOUND</option>
<option value="out">OUTBOUND</option>
</select>
Port: <input type="number" name="port" required>
<button class="btn">Block</button>
</form>

<table class="table">
<tr>
<th>Chain</th>
<th>Line</th>
<th>Rule</th>
<th>Action</th>
</tr>
{% for r in rules %}
<tr>
<td>{{ r.split()[0] }}</td>
<td>{{ r.split()[1] }}</td>
<td style="color:#da3633;font-weight:bold;">{{ r }}</td>
<td>
<form method="POST" action="/delete">
<input type="hidden" name="chain" value="{{ r.split()[0] }}">
<input type="hidden" name="num" value="{{ r.split()[1] }}">
<button class="btn-delete">Delete</button>
</form>
</td>
</tr>
{% endfor %}
</table>

</div>
</body>
</html>
HTML

./run.sh
ls
rm -rf .git
git init
git add .
git commit -m "Initial commit – Personal Firewall Controller"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Personal-Firewall-Controller.git
git push -u origin main --force
sudo iptables -L OUTPUT --line-numbers
sudo iptables -D OUTPUT <rule_number>
sudo iptables -D OUTPUT 7
git push -u origin main --force
curl -I https://github.com
sudo iptables -F
sudo iptables -x
sudo iptables -X
git push -u origin main --force
echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf
ping -c 3 github.com
git push
deacctivate
deactivate
ping -c 3 github.com
git push
ip a
cat > /etc/resolv.conf << EOF
nameserver 8.8.8.8
nameserver 1.1.1.1
nameserver 8.8.4.4
EOF

curl -I https://github.com
sudo bash -c 'cat > /etc/resolv.conf << EOF
nameserver 8.8.8.8
nameserver 1.1.1.1
nameserver 8.8.4.4
EOF'
ping -c 3 google.com
sudo iptables -L OUTPUT --line-numbers
sudo iptables -L INPUT --line-numbers
sudo iptables -t nat -L --line-numbers
sudo iptables -t mangle -L --line-numbers
sudo iptables -S
sudo ufw status verbose
sudo ufw allow 53
sudo iptables -P INPUT ACCEPT
sudo iptables -P FORWARD ACCEPT
ping -c 3 google.com
curl -I https://github.com
sudo iptables -A INPUT -p udp --sport 53 -j ACCEPT
sudo iptables -A INPUT -p tcp --sport 53 -j ACCEPT
ping -c 3 google.com
sudo bash -c 'cat > /etc/resolv.conf << EOF
nameserver 8.8.8.8
nameserver 1.1.1.1
EOF'
git push -u origin main --force
git remote -v
git remote set-url origin https://github.com/blacklatch-cybersecurity/Blacklatch-Personal-Firewall.git
git remote -v
git push -u origin main --force
git remote -v
./run.sh
exit
cd ~/cyber-projects/packet-sniffer
python3 app/app.py
ls -R ~/cyber-projects/packet-sniffer
nano app.py
nano index.html
ps aux | grep app.py
tail -n 20 /root/cyber-projects/packet-sniffer/packets.log
ls -l /root/cyber-projects/packet-sniffer/packets.log
python3 app/app.py
run.sh
./run.sh
tail -f /root/cyber-projects/personal-firewall/traffic.log
curl https://indyanet.com/
curl https://indyanet.com/ -k
sudo pkill -f monitor.py
ps aux | grep monitor.py
rm -f /root/cyber-projects/personal-firewall/traffic.log
touch /root/cyber-projects/personal-firewall/traffic.log
cd /root/cyber-projects/personal-firewall
sudo python3 monitor.py
cd /root/cyber-projects/personal-firewall
ls
rm -rf .git
git init
git add .
git commit -m "Initial commit - Personal Firewall Controller"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Personal-Firewall-Controller.git
git push -u origin main --force
cd /root/cyber-projects/personal-firewall
ls
rm -rf .git
git init
git add .
git commit -m "Initial commit – Blacklatch Personal Firewall"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Blacklatch-Personal-Firewall.git
git branch -M main
[200~git push -u origin main --force
git push -u origin main --force
cat > README.md <<'EOF'
# Blacklatch Personal Firewall  
A lightweight, Python-powered firewall controller for Linux systems built using Flask and iptables.  
Developed under the Blacklatch Cybersecurity Defense initiative.

---

## 🔥 Overview  
This project provides a simple yet powerful web-based interface to manage Linux firewall rules.  
It allows security teams, SOC analysts, and system administrators to:

✅ Block inbound ports  
✅ Block outbound ports  
✅ Insert rules at the top of the chain (priority rules)  
✅ List active DROP rules  
✅ Delete firewall rules  
✅ Log all actions taken by the user  
✅ Provide clean, dark UI for professional SOC-like usage

---

## 🛠 Technology Stack  
- **Python 3**  
- **Flask** (Web UI)  
- **iptables** (Firewall backend)  
- **HTML / CSS**  
- **Linux host environment**  

---

## 📁 Project Structure


---
## 🚀 Running the Project
### 1) Start Flask Server
```bash
sudo python3 app/app.py

sudo python3 app/app.py
mkdir -p ~/cyber-projects/packet-sniffer/app/templates
cd ~/cyber-projects/packet-sniffer
cat > sniffer.py <<'PY'
#!/usr/bin/env python3
import subprocess

# Live tcpdump output piped in real-time
cmd = ["sudo", "tcpdump", "-l", "-n", "-i", "any"]
process = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)

# Write every line to log
with open("packets.log", "a") as f:
    for line in process.stdout:
        f.write(line)
        f.flush()
PY

sudo python3 sniffer.py
which tcpdump || echo "tcpdump missing"
tcpdump --version 2>/dev/null || true
sudo tcpdump -l -n -i any -c 5
pwd
ps aux | grep sniffer.py
ls -l packets.log || echo "packets.log not found"
tail -n 20 packets.log 2>/dev/null || echo "packets.log empty or not accessible"
sudo pkill -f sniffer.py || true
cd ~/cyber-projects/packet-sniffer
sudo python3 sniffer.py
python3 app/app.py
nano app/app.py
cat > ~/cyber-projects/packet-sniffer/app/templates/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
<title>Blacklatch Packet Sniffer</title>
<meta http-equiv="refresh" content="3">
<style>
body { background: #0d1117; color: #e6edf3; font-family: Arial; }
.container { width: 900px; margin: auto; padding: 20px; background: #161b22;
             border-radius: 12px; margin-top: 40px; }
pre { background: #0d1117; padding: 10px; border-radius: 8px;
      max-height: 600px; overflow-y: scroll; }
</style>
</head>
<body>
<div class="container">
<h2>Blacklatch Live Packet Sniffer</h2>
<pre>
{% for p in packets %}
{{p}}
{% endfor %}
</pre>
</div>
</body>
</html>
HTML

cd ~/cyber-projects/packet-sniffer
python3 app/app.py
rm -f /root/cyber-projects/packet-sniffer/app/app.py
nano app/app.py
pip install flask
source ~/cyber-projects/packet-sniffer/venv/bin/activate
nope
ls ~/cyber-projects/packet-sniffer
source venv/bin/activate
cd ~/cyber-projects/packet-sniffer
python3 -m venv venv
source venv/bin/activate
cat > ~/cyber-projects/packet-sniffer/activate.sh <<'EOF'
#!/bin/bash
cd ~/cyber-projects/packet-sniffer || exit
# create venv if missing
[ -d venv ] || python3 -m venv venv
# activate
source venv/bin/activate
echo "✅ Virtual environment activated at: $(pwd)/venv"
echo "To run your Flask app: python3 app/app.py"
EOF

chmod +x ~/cyber-projects/packet-sniffer/activate.sh
bash ~/cyber-projects/packet-sniffer/activate.sh
# auto-activate packet-sniffer venv when entering the folder
cd() {     builtin cd "$@" || return;     if [ -f "venv/bin/activate" ]; then         source venv/bin/activate >/dev/null 2>&1;         echo "✅ auto-activated venv for $(pwd)";     fi; }
source ~/.bashrc
cd ~/cyber-projects/packet-sniffer
which python
python3 app/app.py
rm -f /root/cyber-projects/packet-sniffer/app/app.py
nano app/app.py
pip install flask
python3 /root/cyber-projects/packet-sniffer/app/app.py
rm -rf /root/cyber-projects/packet-sniffer/app
mkdir -p /root/cyber-projects/packet-sniffer/app/templates
nano app/app.py
nano index.html
ls /root/cyber-projects/packet-sniffer/app/templates
python3 /root/cyber-projects/packet-sniffer/app/app.py
rm -f /root/cyber-projects/packet-sniffer/app/app.py
nano /root/cyber-projects/packet-sniffer/app/app.py
head -n 5 /root/cyber-projects/packet-sniffer/app/app.py
ls /root/cyber-projects/packet-sniffer/app/templates
nano /root/cyber-projects/packet-sniffer/app/templates/index.html
ls /root/cyber-projects/packet-sniffer/app/templates
python3 /root/cyber-projects/packet-sniffer/app/app.py
deactivate
git init
git add .
git commit -m "Initial commit - Blacklatch Packet Sniffer"
git remote add origin https://github.com/blacklatch-cybersecurity/Blacklatch-Packet-Sniffer.git
git remote -v
git branch -M main
git push -u origin main --force
cat > README.md <<'EOF'
# 🛰️ Blacklatch Packet Sniffer

A real-time **network packet sniffer** with a clean Flask web dashboard — developed under the Blacklatch Cybersecurity project line.

## ⚙️ Features
- Captures live packets via tcpdump backend
- Displays traffic on a web UI (auto-refresh every 3s)
- Works on Linux (Parrot, BlackArch, Kali)
- Simple and stable — no Scapy dependency

## 🧩 Structure

EOF'
exit

git add README.md
nano README.md
git add README.md
git commit -m "Added README.md"
git push
bash run.sh
sudo /root/cyber-projects/packet-sniffer/run.sh
cd /root/cyber-projects/packet-sniffer
nano run.sh
chmod +x run.sh
bash run.sh
deactivate
bash run.sh
cd /root/cyber-projects/packet-sniffer
git add run.sh
git commit -m "Added auto-run launcher"
git push
exit
tail -f events.log
[200~cd ~/cyber-projects/ai-threat-profiler
~cd ~/cyber-projects/ai-threat-profiler
cd ~/cyber-projects/ai-threat-profiler
exit
cd ~/cyber-projects/ai-threat-profiler
source venv/bin/activate
tail -f events.log
python3 profiler.py
cd /blacklatch_ai
cd ~/blacklatch_ai
nano utilities.py
nano app.py
uvicorn app:app --reload
source /venv/bin/activate
pkg update && pkg upgrade -y
pkg install git -y
sudo apt update && sudo apt install git -y
apt update && apt install git -y
git --version
pkg update && pkg upgrade -y
apt update && apt upgrade -y
git clone https://github.com/darkstux1/WormGPT.git
cd WormGPT
ls -la
less README.md
cd ~/cyber-projects/ai-threat-profiler
bash run.sh
exit
mkdir -p ~/cyber-projects/malware-behavior-ai
cd ~/cyber-projects/malware-behavior-ai
python3 -m venv venv
source venv/bin/activate
pip install flask pandas scikit-learn tinydb
nano behaviors.csv
nano analyzer.py
nano simulate.py
nano /app/app.py
mkdir -p ~/cyber-projects/malware-behavior-ai/app/templates
ls -R ~/cyber-projects/malware-behavior-ai
nano ~/cyber-projects/malware-behavior-ai/app/app.py
nano ~/cyber-projects/malware-behavior-ai/app/templates/index.html
cd ~/cyber-projects/malware-behavior-ai
source venv/bin/activate
python3 simulate.py
cat > simulate.py <<'PY'
#!/usr/bin/env python3
import time, random

behaviors = [
    "Process attempts to modify startup registry key",
    "Executable creates new scheduled task",
    "Program tries to dump LSASS memory",
    "Process opens SAM registry hive",
    "Executable attempts to connect to external IP repeatedly",
    "Program downloads file from suspicious domain",
    "Process enumerates running services",
    "Program opens many files in system32",
    "Script deletes shadow copies",
    "User login successful"
]

while True:
    b = random.choice(behaviors)
    print("[+] Behavior:", b)
    with open("behaviors.log", "a") as f:
        f.write(b + "\n")
    time.sleep(random.uniform(1.0, 2.5))
PY

chmod +x simulate.py
python3 simulate.py
cat > analyzer.py <<'PY'
#!/usr/bin/env python3
import time
import pandas as pd
from pathlib import Path
from sklearn.pipeline import make_pipeline
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression
from tinydb import TinyDB

BASE = Path(__file__).parent.resolve()
LOGFILE = BASE / "behaviors.log"
TRAIN = BASE / "data" / "behaviors.csv"
DB = TinyDB(BASE / "results.json")

def train():
    df = pd.read_csv(TRAIN)
    X, y = df["text"], df["label"]
    model = make_pipeline(
        TfidfVectorizer(ngram_range=(1,2), max_features=1500),
        LogisticRegression(max_iter=1000)
    )
    model.fit(X, y)
    return model

def run(model):
    last = 0
    LOGFILE.touch(exist_ok=True)
    print("🧠 Monitoring malware behavior logs...")
    while True:
        size = LOGFILE.stat().st_size
        if size > last:
            with open(LOGFILE) as f:
                f.seek(last)
                for line in f:
                    line = line.strip()
                    if not line:
                        continue
                    pred = model.predict([line])[0]
                    prob = max(model.predict_proba([line])[0])
                    DB.insert({
                        "time": time.strftime("%Y-%m-%d %H:%M:%S"),
                        "text": line,
                        "prediction": pred,
                        "score": round(prob * 10, 2)
                    })
                    print(f"[+] {pred} | {round(prob*10,2)} → {line}")
            last = size
        time.sleep(1)

if __name__ == "__main__":
    model = train()
    run(model)
PY

chmod +x analyzer.py
cat > analyzer.py <<'PY'
#!/usr/bin/env python3
import time
import pandas as pd
from pathlib import Path
from sklearn.pipeline import make_pipeline
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression
from tinydb import TinyDB

BASE = Path(__file__).parent.resolve()
LOGFILE = BASE / "behaviors.log"
TRAIN = BASE / "data" / "behaviors.csv"
DB = TinyDB(BASE / "results.json")

def train():
    df = pd.read_csv(TRAIN)
    X, y = df["text"], df["label"]
    model = make_pipeline(
        TfidfVectorizer(ngram_range=(1,2), max_features=1500),
        LogisticRegression(max_iter=1000)
    )
    model.fit(X, y)
    return model

def run(model):
    last = 0
    LOGFILE.touch(exist_ok=True)
    print("🧠 Monitoring malware behavior logs...")
    while True:
        size = LOGFILE.stat().st_size
        if size > last:
            with open(LOGFILE) as f:
                f.seek(last)
                for line in f:
                    line = line.strip()
                    if not line:
                        continue
                    pred = model.predict([line])[0]
                    prob = max(model.predict_proba([line])[0])
                    DB.insert({
                        "time": time.strftime("%Y-%m-%d %H:%M:%S"),
                        "text": line,
                        "prediction": pred,
                        "score": round(prob * 10, 2)
                    })
                    print(f"[+] {pred} | {round(prob*10,2)} → {line}")
            last = size
        time.sleep(1)

if __name__ == "__main__":
    model = train()
    run(model)
PY

chmod +x analyzer.py
python3 simulate.py
deactivate
git init
git add .
git commit -m "Initial release"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/Malware-Behavior-AI.git
git push -u origin main --force
cd ~/cyber-projects/ai-threat-profiler
cat > README.md <<'MD'
# ⚡ Blacklatch AI Threat Profiler v1

An AI-driven SOC prototype that detects, classifies, and visualizes simulated cyber threats in real-time — built by **Blacklatch Cyber Defense**.

## Overview
This local-only project simulates events, classifies them with a TF-IDF + LogisticRegression pipeline, stores results in TinyDB, and exposes a live Flask dashboard.

## Contents
- `generate_logs.py` — synthetic log generator (events.log)
- `profiler.py` — trains model and classifies events into `profiles.json`
- `app/` — Flask dashboard
- `data/` — training CSVs
- `venv/` — Python virtual environment (ignored)
- `run.sh` — launcher

## Quick start
```bash
cd ~/cyber-projects/ai-threat-profiler
bash run.sh
# open http://127.0.0.1:8090

exit ()

git init
git add .
git commit -m "Initial commit — Blacklatch AI Threat Profiler v1"
git branch -M main
git add .
git commit -m "Update: ready for GitHub" || echo "Nothing to commit"
git remote add origin https://github.com/blacklatch-cybersecurity/Blacklatch-AI-Threat-Profiler.git
git push -u origin main
git remote set-url origin https://github.com/blacklatch-cybersecurity/Blacklatch-AI-Threat-Profiler.git
git push -u origin main
git pull --rebase origin main
git push origin main
sudo apt install bpfcc-tools python3-bpfcc linux-headers-$(uname -r)
exit
msfconsole
ls
git clone https://github.com/sundowndev/phoneinfoga.git
cd phoneinfoga
sudo apt install docker.io -y
sudo systemctl enable --now docker
wget https://github.com/sundowndev/phoneinfoga/releases/latest/download/phoneinfoga_Linux_x86_64.tar.gz
tar -xvf phoneinfoga_Linux_x86_64.tar.gz
chmod +x phoneinfoga
./phoneinfoga scan -n "+919702962052"
make build
grep -R --line-number --ignore-case "+919702962052" . 2>/dev/null || true
grep -R --line-number --ignore-case "919702962052" . 2>/dev/null || true
find . -type f -mmin -30 -ls
ls -la output reports results 2>/dev/null || true
./phoneinfoga scan -n "+919702962052" > phoneinfoga_scan_+919702962052.txt
./phoneinfoga scan -n "+919702962052" --format json > phoneinfoga_scan_+919702962052.json
./phoneinfoga scan -n "+919702962052" -o json > phoneinfoga_scan_+919702962052.json
cd /home/blacklatch/phoneinfoga
./phoneinfoga scan -n "+919702962052" > ~/Downloads/phoneinfoga_+919702962052.txt
msfconsole
setoolkit
exit
cd ~/cyber-projects/syscall-threat-hunter
sudo python3 collector.py
chmod +x collector.py
rm collector.py
nano collector.py
sudo python3 collector.py
head -n 20 syscalls.log
nano collector.py
rm syscalls.log
touch syscalls.log
sudo python3 collector.py
tail -n 10 syscalls.log
python3 app/app.py
cd ~/cyber-projects/syscall-threat-hunter
source venv/bin/activate
pip install tailer
python3 app/app.py
cd ~/cyber-projects/syscall-threat-hunter
source venv/bin/activate
sudo python3 collector.py
curl http://127.0.0.1:8099
git clone https://github.com/sherlock-project/sherlock.git
cd sherlock
virtualenv .
source bin/activate
source /venv/bin/activate
python3 -m sherlock_project user123 user789
pip install virtualenv
virtualenv .
git clone https://github.com/sherlock-project/sherlock.git
cd sherlock
v
virtualenv .
pip install virtualenv
apt install python3-venv -y
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python3 sherlock.py balamurugan
exit
mkdir -p ~/osint-tools
cd ~/osint-tools
git clone https://github.com/sherlock-project/sherlock.git
cd sherlock
apt install python3-venv -y
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
ls
find ~/osint-tools -maxdepth 3 -name "requirements.txt"
pip install .
python3 -m sherlock_project balamurugan
python3 -m sherlock_project blacklatch
git clone https://github.com/sherlock-project/sherlock.git ~/osint-tools/sherlock
cd ~/osint-tools/sherlock
python3 -m venv venv && source venv/bin/activate
pip install .
exit
git clone https://github.com/soxoj/maigret.git ~/osint-tools/maigret
cd ~/osint-tools/maigret
python3 -m venv venv && source venv/bin/activate
pip install -r requirements.txt
pip install snscrape
snscrape instagram-search "from:balamurugan24 since:2019-01-01" --jsonl
exit
nano osint-pipeline.sh
chmod +x ~/osint-tools/osint-pipeline.sh
cd ~/osint-tools/osint-pipeline.sh
chmod +x ~/osint-pipeline.sh
mkdir -p ~/osint-tools
mv ~/osint-pipeline.sh ~/osint-tools/osint-pipeline.sh
chmod +x ~/osint-tools/osint-pipeline.sh
nano osint-pipeline.sh
find /home/blacklatch -maxdepth 3 -type f -name "osint-pipeline.sh"
chmod +x /home/blacklatch/osint-pipeline.sh
find /home/blacklatch -maxdepth 3 -type f -name "*.sh"
mv root ~/osint-tools/osint-pipeline.sh
mv home ~/osint-tools/osint-pipeline.sh
chmod +x /home/blacklatch/osint-pipeline.sh
mkdir -p /home/blacklatch/osint-tools
mv /home/blacklatch/osint-pipeline.sh /home/blacklatch/osint-tools/osint-pipeline.sh
chmod +x /home/blacklatch/osint-tools/osint-pipeline.sh
ls -l /home/blacklatch/osint-tools | grep osint-pipeline.sh
head -n 20 /home/blacklatch/osint-tools/osint-pipeline.sh
cd /home/blacklatch/osint-tools
./osint-pipeline.sh example.com
./osint-pipeline.sh instagram.com
sherlock balamurugan24
cd sherlock
exit
ls
cd ~/osint-tools/maigret
source venv/bin/activate
python3 maigret.py john xavier
exit
snscrape twitter-search "from:john xavier" --jsonl > tweets.jsonl
cd sherlock
sherlock axlin george
source /venv/bin/activate
cd /home/blacklatch/osint-tools
./osint-pipeline.sh instagram.com
./osint-pipeline.sh balamurugan
cd sherlock
exit
cd ~/cyber-projects/syscall-threat-hunter
source venv/bin/activate
python3 -m venv venv
source venv/bin/activate
pip install flask tailer
sudo apt install bpfcc-tools python3-bcc -y
sudo apt update
sudo apt install software-properties-common -y
sudo add-apt-repository ppa:hadret/bpfcc -y
sudo apt update
sudo apt install bpfcc-tools python3-bcc linux-headers-$(uname -r) -y
sudo apt install bpfcc-tools python3-bpfcc -y
dpkg -l | grep bcc
pip install bcc
python3 -c "from bcc import BPF; print('✅ BCC ready')"
sudo python3 collector.py
nano collector.py
sudo python3 collector.py
mkdir -p app/templates
nano app/app.py
nano app/templates/index.html
sudo python3 collector.py
cat > collector.py <<'PY'
from bcc import BPF
from datetime import datetime

LOGFILE = "syscalls.log"

program = r"""
TRACEPOINT_PROBE(syscalls, sys_enter_execve) {
    char filename[256];
    bpf_probe_read_user_str(filename, sizeof(filename), args->filename);
    bpf_trace_printk("EXEC:%s\n", filename);
    return 0;
}
"""

b = BPF(text=program)
print("🔥 Syscall Tracepoint Hunter Started (Tracepoint Mode — fully compatible)")

with open(LOGFILE, "a") as log:
    while True:
        try:
            (task, pid, cpu, flags, ts, msg) = b.trace_fields()
            now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

            line = f"{now} | PID {pid} | {msg.decode('utf-8', 'ignore').strip()}"
            print(line)
            log.write(line + "\n")

        except KeyboardInterrupt:
            print("Stopping...")
            break
PY

sudo python3 collector.py
cd /root/cyber-projects/syscall-threat-hunter
rm -rf venv
deactivate
nano .gitignore
git init
git add .
git commit -m "Initial commit - Blacklatch Syscall Threat Hunter"
https://github.com/blacklatch/syscall-threat-hunter.git
git remote add origin https://github.com/blacklatch-cybersecurity/syscall-threat-hunter.git
git branch -M main
git push -u origin main
cd ~/cyber-projects/syscall-threat-hunter
python3 app/app.py
sudo pkill -f app.py
sudo pkill -f flask
ps aux | grep app.py
nano app/app.py
nano app/templates/index.html
cd ~/cyber-projects/syscall-threat-hunter
source venv/bin/activate
python3 app/app.py
curl -v http://127.0.0.1:8099
ps aux | grep app.py
sudo pkill -f app.py
sudo pkill -f flask
ls -R /root/cyber-projects/syscall-threat-hunter
nano /root/cyber-projects/syscall-threat-hunter/app/app.py
nano /root/cyber-projects/syscall-threat-hunter/app/templates/index.html
cd /root/cyber-projects/syscall-threat-hunter
source venv/bin/activate
python3 app/app.py
mkdir -p ~/cyber-projects/network-ai-analyzer
cd ~/cyber-projects/network-ai-analyzer
mkdir logs
cat > requirements.txt << 'EOF'
scapy
pandas
scikit-learn
EOF

sudo apt install python3-pip -y
pip3 install -r requirements.txt
source venv/bin/activate
python3 venv venv
python3 -m venv venv
source venv/bin/activate
cat > model.py << 'PY'
from sklearn.ensemble import IsolationForest
import joblib
import numpy as np

cat > model.py << 'PY'
from sklearn.ensemble import IsolationForest
import joblib
import numpy as np

def train_model():
    normal_data = np.random.rand(500, 4)
    model = IsolationForest(contamination=0.05)
    model.fit(normal_data)
    joblib.dump(model, "model.bin")
    print("Model trained & saved as model.bin")

if __name__ == "__main__":
    train_model()
PY

v
python3 model.py
rm -rf model.py
cat > model.py << 'PY'
from sklearn.ensemble import IsolationForest
import joblib
import numpy as np

def train_model():
    normal_data = np.random.rand(500, 4)
    model = IsolationForest(contamination=0.05)
    model.fit(normal_data)
    joblib.dump(model, "model.bin")
    print("Model trained & saved as model.bin")

if __name__ == "__main__":
    train_model()
PY

python3 model.py
pip install --upgrade pip setuptools wheel
pip install scikit-learn
pip install scikit-learn --no-cache-dir
python3 -c "import sklearn; print('OK')"
python3 model.py
cat > capture.py << 'PY'
from scapy.all import sniff, IP, TCP, UDP
from datetime import datetime

def extract_features(packet):
    if packet.haslayer(IP):
        src = packet[IP].src
        dst = packet[IP].dst
        length = len(packet)
        proto = packet[IP].proto
        return [src, dst, length, proto]
    return None

def start_capture(callback):
    sniff(prn=lambda pkt: callback(extract_features(pkt)), store=False)
PY

cat > analyzer.py << 'PY'
import joblib
from datetime import datetime
from capture import start_capture
import numpy as np

model = joblib.load("model.bin")

def log_event(msg):
    with open("logs/network.log", "a") as f:
        f.write(msg + "\n")

def analyze(features):
    if not features:
        return

    src, dst, length, proto = features
    x = np.array([[length, proto, int(src.split('.')[-1]), int(dst.split('.')[-1])]])
    score = model.predict(x)[0]

    if score == -1:
        alert = f"[ALERT] {datetime.now()} Suspicious traffic {src} → {dst} LEN={length} PROTO={proto}"
        print(alert)
        log_event(alert)
    else:
        print(f"[OK] {src} → {dst}")

if __name__ == "__main__":
    print("🔥 Network AI Analyzer Started — Listening on all interfaces...")
    start_capture(analyze)
PY

sudo python3 analyzer.py
cat > model.py << 'PY'
from sklearn.ensemble import IsolationForest
import numpy as np
import pickle

X = np.random.rand(100, 1)

model = IsolationForest(contamination=0.1, random_state=42)
model.fit(X)

with open("model.bin", "wb") as f:
    pickle.dump(model, f)

print("Model saved: model.bin")
PY

python3 model.py
ls -lh model.bin
python3 dashboard.py
sudo python3 analyzer.py
cd network-ai-analyzer
git init
git add .
git commit -m "Initial commit - Network AI Analyzer"
git branch -M main
git remote add origin https://github.com/blacklatch/network-ai-analyzer.git
git push -u origin main
git remote add origin https://github.com/blacklatch-cybersecurity/network-ai-analyzer.git
git branch -M main
git remote add origin https://github.com/blacklatch/network-ai-analyzer.git
git push -u origin main
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/network-ai-analyzer.git
git push -u origin main
git remote remove origin
git remote -v
https://github.com/blacklatch-cybersecurity/network-ai-analyzer.git
git branch -M main
git push -u origin main
git remote add origin https://github.com/blacklatch-cybersecurity/network-ai-analyzer.git
git branch -M main
git push -u origin main
mkdir ~/cyber-projects/log-correlator-ai
cd ~/cyber-projects/log-correlator-ai
python3 -m venv venv
source venv/bin/activate
pip install pandas scikit-learn flask numpy
nano correlator.py
mkdir logs
nano logs/firewall.csv
nano logs/syslog.csv
nano logs/auth.csv
nano logs/ids.csv
python3 correlator.py
mkdir -p ~/cyber-projects/log-correlator-ai
cd ~/cyber-projects/log-correlator-ai
python3 -m venv venv
source venv/bin/activate
cat > requirements.txt <<'EOF'
flask
pandas
scikit-learn
networkx
plotly
joblib
python-dateutil
EOF

pip install --upgrade pip setuptools wheel
pip install -r requirements.txt
mkdir -p logs data
nano logs/firewall.csv
nano logs/syslog.csv
nano logs/ids.csv
nano logs/auth.csv
nano data/mitre_mapping.csv
nano correlator.py
nano graph_builder.py
nano app.py
nano templates/index.htm

mkdir -p templates
nano templates/index.html
nano templates/graph.html
cat > .gitignore <<'EOF'
venv/
__pycache__/
*.pyc
*.log
model.bin
EOF

python3 correlator.py
# This prints anomalies (if any) and also creates model.bin
python3 app.py
nano correlator.py
rm -f model.bin
python3 correlator.py
python3 app.py
nano correlator.py
fw, sys, ids, auth = correlator.load_logs()
python3 app.py
nano templates/index.html
nano app.py
python3 app.py
cd ~/cyber-projects/log-correlator-ai
# Backup old UI first (in case)
mkdir -p backup_ui && mv app/templates app/static backup_ui/ 2>/dev/null || true
mv app.py correlator.py backup_ui/ 2>/dev/null || true
nano app.py
nano app/templates/graph.html
mkdir -p templates
nano app/templates/graph.html
app/templates/graph.html
cd ~/cyber-projects/log-correlator-ai
mkdir -p app/templates
mkdir -p app/static
ls -R app
nano app/templates/graph.html
nano requirements.txt
nano run.sh
chmod +x run.sh
nano correlator.py
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
./run.sh
# init or set remote
git init
git checkout -b main
git add .
git commit -m "feat(ui): rebuild threat graph UI with Vis.js + timeline + MITRE mapping"
# add remote if not present (replace URL)
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/blacklatch-cybersecurity/log-correlator-ai.git
# pull if remote has commits (safer)
git fetch origin main || true
# then push
git push -u origin main
# init or set remote
git init
git checkout -b main
git add .
git commit -m "feat(ui): rebuild threat graph UI with Vis.js + timeline + MITRE mapping"
# add remote if not present (replace URL)
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/blacklatch-cybersecurity/log-correlator-ai.git
# pull if remote has commits (safer)
git fetch origin main || true
# then push
git push -u origin main
deactivate
exit
cd ~/cyber-projects || mkdir -p ~/cyber-projects && cd ~/cyber-projects
mkdir -p ultra-url-radar && cd ultra-url-radar
python3 -m venv venv
source venv/bin/activate
cat > requirements.txt <<'REQ'
flask==3.1.2
requests==2.31.0
tldextract==3.4.0
dnspython==2.4.2
whois==0.9.17
scikit-learn==1.3.2
pandas==2.2.3
numpy==1.27.6
python-magic==0.4.27
cryptography==41.0.4
uvicorn==0.23.2
gunicorn==21.2.0
python-whois==0.7.3
validators==0.20.0
beautifulsoup4==4.12.2
jinja2==3.1.6
REQ

pip install -r requirements.txt
cat > requirements.txt <<'REQ'
flask==3.1.2
requests==2.31.0
tldextract==3.4.0
dnspython==2.4.2
whois==0.9.17
scikit-learn==1.3.2
pandas==2.2.3
numpy==1.26.4
python-magic==0.4.27
cryptography==41.0.4
uvicorn==0.23.2
gunicorn==21.2.0
python-whois==0.7.3
validators==0.20.0
beautifulsoup4==4.12.2
jinja2==3.1.6
REQ

pip install -r requirements.txt
nano features.py
nano model.py
nano scanner.py
source venv/bin/activate
python3 scanner.py -u "http://instagram.com/login"
nano app/dashboard.py
mkdir app/dashboard.py
mkdir dashboard.py
nano app/dashboard.py
mkdir -p app/templates
mkdir engines
mkdir data
touch app/__init__.py
nano app/dashboard.py
nano app/app.py
nano app/templates/index.html
nano run.sh
chmod +x run.sh
./run.sh
from model import load_model, score_url, build_and_train
touch __init__.py
touch engines/__init__.py
touch app/__init__.py
./run.sh
nano app/app.py
touch __init__.py
touch app/__init__.py
touch engines/__init__.py
ls -R
./run.sh
ls -R ~/cyber-projects/ultra-url-radar
ls -1 ~/cyber-projects/ultra-url-radar
./run.sh
nano run.sh
nano app/app.py
./run.sh
rm -rf app
mkdir -p app/templates
mkdir -p engines
nano engines/model.py
nano app/app.py
mkdir -p app/templates
nano app/templates/index.html
nano run.sh
chmod +x run.sh
./run.sh
nano app/templates/index.html
./run.sh
nano engines/model.py
nano app/app.py
source venv/bin/activate
./run.sh
python3 app/app.py
./run.sh
curl -s -X POST -H "Content-Type: application/json" -d '{"url":"https://google.com"}' http://127.0.0.1:8090/api/scan | jq .
curl -s -X POST -H "Content-Type: application/json" -d '{"url":"http://login-free-gift-claim.ru"}' http://127.0.0.1:8090/api/scan | jq .
python3 - <<EOF
from engines.model import load_model
load_model()
EOF

nano run.sh
chmod +x run.sh
nano engines/model.py
./run.sh
curl -X POST -H "Content-Type: application/json" -d '{"url":"http://google.com"}' http://127.0.0.1:8090/api/scan
ls engines
nano app/app.py
nano run.sh
chmod +x run.sh
./run.sh
nano engines/model.py

nano app/templates/index.html
nano run.sh
chmod +x run.sh
./run.sh
rm -f model.bin
./run.sh
nano README.md
git init
git add .
git commit -m "Ultra URL Radar - initial ultra-mode commit"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/ultra-url-radar.git
git push -u origin main
source venv/bin/activate
python3 -c "from model import build_and_train; build_and_train(None)"
./run.sh
rm -f model.bin
cd ~/cyber-projects/ultra-url-radar
nano engines/model.py
python3 - << 'EOF'
from engines.model import build_model
build_model()
print("MODEL REBUILT SUCCESSFULLY")
EOF

curl -X POST -H "Content-Type: application/json" -d '{"url":"http://secure-paypal-login-security-update.com"}' http://127.0.0.1:8090/api/scan
./run.sh
nano app/app.py
ls app/templates
mkdir -p app/templates
nano app/templates/index.html
pkill -f "flask"
pkill -f "app.py"
rm -f model.bin
python3 - << 'EOF'
from engines.model import build_model
build_model()
print("MODEL OK")
EOF

./run.sh
cd ~/cyber-projects/threat-normalizer-ai
git init
git add .
git commit -m "Initial upload of Threat Normalizer AI"
git remote add origin https://github.com/blacklatch/threat-normalizer-ai.git
git branch -M main
git push -u origin main
git remote add origin https://github.com/blacklatch-cybersecurity/threat-normalizer-ai.git
git push -u origin main
git remote add origin https://github.com/blacklatch-cybersecurity/threat-normalizer-ai.git
git branch -M main
git push -u origin main
git remote remove origin
git remote add origin https://github.com/blacklatch-cybersecurity/threat-normalizer-ai.git
git push -u origin main
git push -u origin main --force
git pull origin main --allow-unrelated-histories
git push -u origin main
git push -u origin main --force
mkdir ~/cyber-projects/threat-normalizer-ai
cd ~/cyber-projects/threat-normalizer-ai
python3 -m venv venv
source venv/bin/activate
pip install flask pandas scikit-learn numpy
nano normalizer.py
rm -rf normalizer.py
nano normalizer.py
cat > normalizer.py << 'PY'
import re
import json
import pandas as pd

def detect_log_type(log):
    if "DROP" in log or "ACCEPT" in log:
        return "firewall"
    if "Failed password" in log:
        return "auth"
    if "DNS" in log:
        return "dns"
    if "GET" in log or "POST" in log:
        return "proxy"
    return "unknown"

def normalize(log):
    log_type = detect_log_type(log)
    data = {"raw": log, "type": log_type}

    if log_type == "firewall":
        m = re.findall(r"SRC=([\d\.]+)|DST=([\d\.]+)|PROTO=(\w+)", log)
        data.update({
            "src_ip": m[0][0] if m else None,
            "dst_ip": m[1][1] if len(m) > 1 else None,
            "protocol": m[2][2] if len(m) > 2 else None
        })

    elif log_type == "auth":
        m = re.search(r"from ([\d\.]+)", log)
        data["src_ip"] = m.group(1) if m else None
        data["action"] = "failed-login"

    elif log_type == "dns":
        m = re.search(r"query: (\S+)", log)
        data["domain"] = m.group(1) if m else None

    elif log_type == "proxy":
        m = re.search(r"(GET|POST) (\S+)", log)
        data["method"] = m.group(1) if m else None
        data["url"] = m.group(2) if m else None

    return data

def mitre_tag(normalized):
    if normalized["type"] == "auth" and "failed-login" in normalized.get("action",""):
        return ["T1110 Brute Force"]

    if normalized["type"] == "dns":
        return ["T1568 DNS Tunneling"]

    if normalized["type"] == "proxy" and "login" in normalized.get("url",""):
        return ["T1056 Credential Phishing"]

    if normalized["type"] == "firewall" and normalized.get("protocol") == "TCP":
        return ["T1046 Port Scanning"]

    return ["T0000 Unknown"]

def process(log):
    n = normalize(log)
    n["mitre"] = mitre_tag(n)
    return n

if __name__ == "__main__":
    test = "Failed password for root from 192.168.1.10 port 22"
    print(json.dumps(process(test), indent=2))
PY

cat > app.py << 'PY'
from flask import Flask, request, jsonify
from normalizer import process

app = Flask(__name__)

@app.route("/normalize", methods=["POST"])
def norm():
    data = request.json.get("log")
    return jsonify(process(data))

@app.route("/")
def home():
    return "<h1>Threat Normalizer AI — Running</h1>"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8300)
PY

clear
rm -rf normalizer.py
rm -rf app.py
cat > normalizer.py << 'PY'
import re
import json
import pandas as pd

def detect_log_type(log):
    if "DROP" in log or "ACCEPT" in log:
        return "firewall"
    if "Failed password" in log:
        return "auth"
    if "DNS" in log:
        return "dns"
    if "GET" in log or "POST" in log:
        return "proxy"
    return "unknown"

def normalize(log):
    log_type = detect_log_type(log)
    data = {"raw": log, "type": log_type}

    if log_type == "firewall":
        m = re.findall(r"SRC=([\d\.]+)|DST=([\d\.]+)|PROTO=(\w+)", log)
        data.update({
            "src_ip": m[0][0] if m else None,
            "dst_ip": m[1][1] if len(m) > 1 else None,
            "protocol": m[2][2] if len(m) > 2 else None
        })

    elif log_type == "auth":
        m = re.search(r"from ([\d\.]+)", log)
        data["src_ip"] = m.group(1) if m else None
        data["action"] = "failed-login"

    elif log_type == "dns":
        m = re.search(r"query: (\S+)", log)
        data["domain"] = m.group(1) if m else None

    elif log_type == "proxy":
        m = re.search(r"(GET|POST) (\S+)", log)
        data["method"] = m.group(1) if m else None
        data["url"] = m.group(2) if m else None

    return data

def mitre_tag(normalized):
    if normalized["type"] == "auth" and "failed-login" in normalized.get("action",""):
        return ["T1110 Brute Force"]

    if normalized["type"] == "dns":
        return ["T1568 DNS Tunneling"]

    if normalized["type"] == "proxy" and "login" in normalized.get("url",""):
        return ["T1056 Credential Phishing"]

    if normalized["type"] == "firewall" and normalized.get("protocol") == "TCP":
        return ["T1046 Port Scanning"]

    return ["T0000 Unknown"]

def process(log):
    n = normalize(log)
    n["mitre"] = mitre_tag(n)
    return n

if __name__ == "__main__":
    test = "Failed password for root from 192.168.1.10 port 22"
    print(json.dumps(process(test), indent=2))
PY

cat > app.py << 'PY'
from flask import Flask, request, jsonify
from normalizer import process

app = Flask(__name__)

@app.route("/normalize", methods=["POST"])
def norm():
    data = request.json.get("log")
    return jsonify(process(data))

@app.route("/")
def home():
    return "<h1>Threat Normalizer AI — Running</h1>"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8300)
PY

python3 app.py
mkdir -p app/templates
mkdir -p app/static
cat > app.py << 'PY'
from flask import Flask, request, jsonify, render_template
from normalizer import process

app = Flask(__name__, template_folder="app/templates", static_folder="app/static")

@app.route("/")
def index():
    return render_template("index.html")

@app.route("/normalize", methods=["POST"])
def norm():
    log = request.json.get("log")
    return jsonify(process(log))

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8300)
PY

cat > app/templates/index.html << 'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>Threat Normalizer AI</title>
    <style>
        body {
            background: #0d0d0d;
            color: #eee;
            font-family: Arial;
            padding: 30px;
        }
        h1 {
            color: #00eaff;
            font-weight: 600;
        }
        .box {
            background: #1c1c1c;
            padding: 20px;
            border-radius: 8px;
            width: 600px;
        }
        button {
            background: #00eaff;
            color: black;
            padding: 8px 16px;
            border: none;
            cursor: pointer;
            font-weight: 700;
        }
        textarea {
            width: 100%;
            height: 80px;
            background: #111;
            color: #0f0;
            padding: 10px;
            border: 1px solid #333;
        }
        pre {
            background: #000;
            color: #00ff95;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
            white-space: pre-wrap;
        }
    </style>
</head>
<body>

<h1>⚡ Threat Normalizer AI</h1>

<div class="box">
    <label>Enter raw log:</label><br><br>
    <textarea id="log"></textarea><br><br>
    <button onclick="scan()">Normalize + Tag</button>
</div>

<pre id="output"></pre>

<script>
function scan() {
    let log = document.getElementById("log").value;

    fetch("/normalize", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify({log: log})
    })
    .then(res => res.json())
    .then(data => {
        document.getElementById("output").innerText =
            JSON.stringify(data, null, 2);
    })
}
</script>

</body>
</html>
HTML

ksl
python3 app.py
nano app.py
nano app/templates/index.html
nano correlator.py
python3 app.py
mkdir -p app/templates
app/templates/index.html
nano app/templates/index.html
python3 app.py
mkdir -p templates
nano templates/index.html
python3 app.py
clear
exit
clear
mkdir ~/cber-projects/ai-threat-deception
mkdir ~/cyber-projects/ai-threat-deception
cd ~/cyber-projects/ai-threat-deception
nano requirements.txt
pip install -r requirements.txt
source venv venv
source -p venv venv
python3 -m venv venv
source /venv/bin/activate
source venv/bin/activate
mkdir honeypot
nano honeypot/ssh_fake.py
nano honeypot/classifier.py
mkdir model
nano model/train.py
cd model
python3 train.py
pip install scikit-learn
cd ~/cyber-projects/ai-threat-deception/model
python3 train.py
cd ..
mkdir app
nano app/app.py
mkdir app/templates
nano app/templates/index.html
nano run.sh
chmod 
chmod +x run.sh
./run.sh
cd ~/cyber-projects/ai-threat-deception
mkdir -p app/templates app/static/js app/static/css
nano app/app.py
nano app/templates/index.html
nano app/static/css/style.css
nano app/static/js/dashboard.js
./run.sh
nano app/app.py
ls -R
pkill -f flask
pkill -f app.py
./run.sh
tree -L 2
nano app/app.py
cat > model/model.py << 'EOF'
import pickle
import os

BASE_DIR = os.path.dirname(__file__)

MODEL_PATH = os.path.join(BASE_DIR, "model.pkl")
VEC_PATH   = os.path.join(BASE_DIR, "vector.pkl")

model = None
vectorizer = None

def ensure_loaded():
    global model, vectorizer
    if model is None or vectorizer is None:
        load_model()

def load_model():
    global model, vectorizer
    with open(MODEL_PATH, "rb") as f:
        model = pickle.load(f)
    with open(VEC_PATH, "rb") as f:
        vectorizer = pickle.load(f)
    return model, vectorizer

def predict_intent(text: str):
    ensure_loaded()
    X = vectorizer.transform([text])
    pred = model.predict(X)[0]
    return pred
EOF

touch model/__init__.py
nano app/app.p
nano app/app.py
pkill -f app.py
pkill -f flask
./run.sh
ls -R app/templates
nano app/templates/index.html
./run.sh
nano app/app.py
rm model.pkl vector.pkl
./run.sh
nano model/train.py
cd model
python3 train.py
cd model
nano model/train.py
rm -rf model/train.py
nano model/train.py
mkdir model
nano model/train.py
cd model
python3 train.py
ai-threat-deception/model/model/
ai-threat-deception/model/
cd ~/cyber-projects/ai-threat-deception/model
ai-threat-deception/model/
ls
model/model.pkl
mkdir -p model
python3 train.py
cd ~/cyber-projects/ai-threat-deception
./run.sh
source venv/bin/activate
pip install flask python-dateutil joblib
nano app/realtime.py
nano app/app.py
nano data/mitre_map.json
mkdir data
nano data/mitre_map.json
nano app/templates/index.html
nano honeypot/classifier.py
requests.post("http://127.0.0.1:9900/api/push_event", json=evt, timeout=3)
cd ~/cyber-projects/ai-threat-deception
python3 app/app.py
git add app/templates/index.html app/app.py app/realtime.py data/mitre_map.json
git commit -m "Add realtime timeline, heatmap, MITRE mapping (SSE + frontend)"
git push origin main
git checkout -b feat/deception-ui
git push -u origin feat/deception-ui
cd ~/cyber-projects/ai-threat-deception
git init
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/ai-threat-deception.git
git add .
git commit -m "Add real-time deception dashboard, SSE engine, MITRE mapping, timeline & heatmap"
git push -u origin main
git add README.md
git commit -m "Add enterprise README, badges, screenshots & branding"
git push
git pull --rebase origin main
:q
git push origin main
git pull origin main --allow-unrelated-histories
git push origin main
git push origin main --force
git pull --rebase origin main
git push origin main
mkdir ~/cyber-projects/ai-soc-autoresponse
cd ~/cyber-projects/ai-soc-autoresponse
cat > rules_engine.py <<'EOF'
import json

def classify_alert(alert):
    txt = alert.lower()

    if "failed login" in txt or "bruteforce" in txt:
        return "High"

    if "suspicious" in txt or "unknown" in txt:
        return "Medium"

    return "Low"
EOF

cat > actions.py <<'EOF'
import time

def block_ip(ip):
    print(f"[ACTION] Blocking IP: {ip}")
    time.sleep(1)
    return f"IP {ip} blocked."

def disable_user(user):
    print(f"[ACTION] Disabling user: {user}")
    time.sleep(1)
    return f"User {user} disabled."

def send_webhook(msg):
    print(f"[ACTION] Sending webhook: {msg}")
    return "Webhook delivered."
EOF

cat > app.py <<'EOF'
from flask import Flask, request, render_template, jsonify
from rules_engine import classify_alert
from actions import block_ip, disable_user, send_webhook

app = Flask(__name__)

@app.route("/")
def home():
    return render_template("index.html")

@app.route("/api/analyze", methods=["POST"])
def analyze():
    data = request.json
    alert = data.get("alert", "")
    severity = classify_alert(alert)

    actions_taken = []

    if severity == "High":
        if "ip" in data:
            actions_taken.append(block_ip(data["ip"]))
        send_webhook("High severity alert!")
    elif severity == "Medium":
        send_webhook("Medium severity event detected.")
    else:
        pass

    return jsonify({
        "alert": alert,
        "severity": severity,
        "actions": actions_taken
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=9300)
EOF

mkdir -p templates
cat > templates/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Blacklatch SOAR Engine</title>
</head>
<body>
<h2>🛡️ AI SOC Auto-Response Engine</h2>

<form id="alertForm">
    <textarea id="alert" placeholder="Paste alert text..."></textarea><br>
    <input id="ip" placeholder="Threat IP (optional)">
    <button type="submit">Analyze</button>
</form>

<pre id="result"></pre>

<script>
document.getElementById('alertForm').onsubmit = async (e) => {
    e.preventDefault();
    let res = await fetch("/api/analyze", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify({
            alert: document.getElementById('alert').value,
            ip: document.getElementById('ip').value
        })
    });
    document.getElementById('result').innerText = JSON.stringify(await res.json(), null, 2);
};
</script>

</body>
</html>
EOF

cat > run.sh <<'EOF'
export FLASK_APP=app.py
python3 app.py
EOF

chmod +x run.sh
./run.sh
cd ~/cyber-projects/ai-soc-autoresponse
git init
git remote add origin https://github.com/blacklatch-cybersecurity/ai-soc-autoresponse.git
git add .
git commit -m "Initial commit - AI SOAR autoresponse engine"
git branch -M main
git push -u origin main
git branch -M main
git push -u origin main
cd ~/cyber-projects/ai-soc-autoresponse
git remote remove origin 2>/dev/null
git remote add origin https://github.com/blacklatch-cybersecurity/ai-soc-autoresponse.git
git add .
git commit -m "Initial commit - AI SOAR autoresponse engine"
git branch -M main
git push -u origin main
mkdir screenshots
git add README.md screenshots/
git commit -m "Enhanced README aesthetic"
git push
git fetch origin
git reset --hard origin/main
git push -u origin main --force
git pull origin main --allow-unrelated-histories
git add .
git commit -m "Merge remote and local
git commit -m "Merge remote and local"
git push -u origin main'
git push -u origin main
git fetch origin
git reset --hard origin/main
git push -u origin main --force
nano README.md
git add README.md
git commit -m "Updated clean README formatting"
git push
git pull --rebase origin main
git push
exit
mkdir ~/cyber-projects/ai-file-malware-triage
cd ~/cyber-projects/ai-file-malware-triage
nano requirements.txt
apt install libmagic1 libmagic-dev
apt install libmagic-tools
nano run.sh
chmod +x run.sh
nano model/train.py
mkdir model
nano model/train.py
nano engine/__init__.py
mkdir engine
nano engine/__init__.py
nano engine/features.py
nano engine/classify.py
nano engine/analyzer.py
nano app/app.py
mkdir app
nano app/app.py
nano app/templates/index.html
mkdir app/templates
nano app/templates/index.html
nano app/templates/result.html
nano app/static/style.css
mkdir app
mkdir app/static
nano app/static/style.css
nano README.md
curl -F "file=@/path/to/sample.docx" http://127.0.0.1:9700/api/analyze
./run.sh
snano app/app.py
nano app/app.py
nano engine/analyzer.py
./run.sh
cat engine/classify.py
nano engine/classify.py
./run.sh
nano engine/analyzer.py
nano app.py
nano app/app.py
nano app/templates/index.html
nano run.sh
nano README.md
./run.sh
[200~git add .
git commit -m "Final working AI malware triage engine"
git push -u origin main --force
git add .
git commit -m "Final working AI malware triage engine"
git push -u origin main --force
git commit -m "Final working ai malware triage engine"
git push -u origin main --force
git config --global core.excludesfile ~/.gitignore_global
echo "*" > ~/.gitignore_global
git restore .
git clean -fd
cd ~/cyber-projects/ai-file-malware-triage
git init
git add app engine model uploads run.sh requirements.txt README.md
git commit -m "Initial commit: AI Malware Triage Engine"
git remote add origin https://github.com/blacklatch-cybersecurity/ai-file-malware-triage.git
git branch -M main
git push -u origin main --force
[200~git checkout -b main
~
git checkout -b main
git add app engine model run.sh requirements.txt README.md
git commit -m "Initial commit: AI Malware Triage Engine"
git push -u origin main --force
git status
git remote -v
git branch
git push -u origin main --force
git status
git init
git branch -M main
git checkout -b main
git add .
git commit -m "Initial commit: AI File Malware Triage Engine"
git remote remove origin 2>/dev/null
git remote add origin https://github.com/blacklatch-cybersecurity/ai-file-malware-triage.git
git push -u origin main --force
ls -a
git branch -a
git status
git add -A
git commit -m "Initial commit: AI File Malware Triage Engine"
git push -u origin main --force
rm -rf .git
git init
git add .
git commit -m "Initial commit clean"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/ai-file-malware-triage.git
git push -u origin main --force
git branch -a
git status
cd ..
ls -a
┌─[root@blacklatch-sentinel]─[~/cyber-projects]
└──╼ #ls -a
.                    ai-file-malware-triage  blacklatch-cyber-projects  packet-sniffer         ultra-url-radar
..                   ai-soc-autoresponse     log-correlator-ai          personal-firewall
01-15_projects       ai-threat-deception     malware-behavior-ai        syscall-threat-hunter
01-web-vuln-scanner  ai-threat-profiler      network-ai-analyzer        threat-normalizer-ai
┌─[root@blacklatch-sentinel]─[~/cyber-projects]
cd ai-file-malware-triage
rm -rf .git
git init
git add .
rm -rf .git
git init
git add .
git commit -m "Initial commit: AI File Malware Triage Engine"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/ai-file-malware-triage.git
git push -u origin main --force
pwd
ls -al
rm -rf .git
ls -al
git init
git add -A
git commit -m "Initial commit: AI File Malware Triage"
git add -f app engine model run.sh requirements.txt README.md
git commit -m "Force commit project"
git branch -M main
git remote add origin https://github.com/blacklatch-cybersecurity/ai-file-malware-triage.git
git push -u origin main --force
git status
exit
cd ~/cyber-projects/ai-threat-deception
curl -X POST -H "Content-Type: application/json"   -d '{"intent":"brute","text":"ssh brute attempt","src_ip":"10.0.2.99","severity":"high"}'   http://127.0.0.1:9900/api/push_event
clear
exit
mkdir webapp-vuln-scanner
cd webapp-vuln-scanner
nano requirements.txt
nano webapp-vuln-scanner/README.md
mkdir ~/webapp-vuln-scanner
cd ~/webapp-vuln-scanner
nano webapp-vuln-scanner/README.md
mkdir webapp-vuln-scanner keystroke-timing-and-detector       password-analyzer-wordlist       secure-file-storage       phishing-simulator       linux-harden-audit       sqli-playground-detector       secure-chat-e2ee       tracker-blocker-extension
exit
mkdir webapp-vuln-scanner       keystroke-timing-and-detector       password-analyzer-wordlist       secure-file-storage       phishing-simulator       linux-harden-audit       sqli-playground-detector       secure-chat-e2ee       tracker-blocker-extension
mkdir webapp-vuln-scanner
cd webapp-vuln-scanner
mkdir templates
nano webapp-vuln-scanner/README.md
nano webapp-vuln-scanner/safe_scanner.py
nano webapp-vuln-scanner/flask_ui.py
nano webapp-vuln-scanner/templates/index.html
mkdir templates
nano webapp-vuln-scanner/templates/index.html
mkdir -p webapp-vuln-scanner
mkdir -p webapp-vuln-scanner/templates
nano webapp-vuln-scanner/templates/index.html
mkdir keystroke-timing-and-detector
cd keystroke-timing-and-detector
exit
cd keystroke-timing-and-detector
nano requirements.txt
nano keystroke-timing-and-detector/typing_timing.py
mkdir -p keystroke-timing-and-detector/typing_timing.py
nano keystroke-timing-and-detector/typing_timing.py
exit
