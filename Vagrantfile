Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/focal64"
  config.vm.hostname = "flask-blog"
  
  # Network configuration
  config.vm.network "forwarded_port", guest: 5000, host: 5000

  # VM resources
  config.vm.provider "virtualbox" do |v|
    v.memory = 1024
    v.cpus = 2
  end

  # Provisioning
  config.vm.provision "shell", inline: <<-SHELL
    apt-get update
    apt-get install -y python3-pip python3-venv
    
    cd /vagrant
    python3 -m venv venv
    source venv/bin/activate
    pip install -r requirements.txt
    
    # Setup systemd service
    cat > /etc/systemd/system/flask-blog.service << EOF
[Unit]
Description=Flask Blog Application
After=network.target

[Service]
User=vagrant
WorkingDirectory=/vagrant
Environment="PATH=/vagrant/venv/bin"
ExecStart=/vagrant/venv/bin/gunicorn --bind 0.0.0.0:5000 app:app
Restart=always

[Install]
WantedBy=multi-user.target
EOF

    systemctl enable flask-blog
    systemctl start flask-blog
  SHELL
end
