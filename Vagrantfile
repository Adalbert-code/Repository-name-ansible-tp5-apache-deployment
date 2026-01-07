# -*- mode: ruby -*-
# vi: set ft=ruby :

# ============================================================================
# VAGRANTFILE - VM UNIQUE DOCKER + ANSIBLE
# ============================================================================
# Description: Une seule VM avec Docker et Ansible installés
# Ressources: 4GB RAM, 3 CPUs
# IP: 192.168.99.21
# ============================================================================

Vagrant.configure("2") do |config|
  
  config.vm.define "devops-allinone05" do |vm|
    # Box Ubuntu
    vm.vm.box = "eazytraining/ubuntu2204"
    vm.vm.box_version = "1.0"
    
    # Configuration réseau
    vm.vm.network "private_network", type: "static", ip: "192.168.99.21"
    vm.vm.hostname = "devops-allinone05"
    
    # Configuration VirtualBox
    vm.vm.provider "virtualbox" do |v|
      v.name = "devops-allinone05"
      v.memory = 4096
      v.cpus = 3
    end
    
    # Installation Docker
    vm.vm.provision "docker-install", type: "shell" do |shell|
      shell.path = "install_docker.sh"
      shell.env = { 'ENABLE_ZSH' => ENV['ENABLE_ZSH'] }
    end
    
    # Installation Ansible
    vm.vm.provision "ansible-install", type: "shell" do |shell|
      shell.path = "install_ansible.sh"
      shell.env = { 'ENABLE_ZSH' => ENV['ENABLE_ZSH'] }
    end
    
    # Configuration post-installation
    vm.vm.provision "setup", type: "shell", inline: <<-SHELL
      echo "=========================================="
      echo "  CONFIGURATION FINALE"
      echo "=========================================="
      
      # Vérification Docker
      echo " Docker version:"
      docker --version
      
      # Vérification Ansible
      echo " Ansible version:"
      ansible --version | head -n1
      
      # Message de bienvenue
      cat > /etc/motd << 'EOF'
╔══════════════════════════════════════════════════════════╗
║                                                          ║
║     🐳 DOCKER + 📦 ANSIBLE - ALL-IN-ONE	               ║
║                                                          ║
║  IP Address: 192.168.99.21                               ║
║  Docker:     Installé et fonctionnel                     ║
║  Ansible:    Installé et fonctionnel                     ║
║                                                          ║
║  Commandes utiles:                                       ║
║    - docker ps                                           ║
║    - docker compose version                              ║
║    - ansible --version                                   ║
║    - ansible localhost -m ping                           ║
║                                                          ║
╚══════════════════════════════════════════════════════════╝
# EOF

#   # Installation automatique du banner
#   config.vm.provision "shell", inline: <<-SHELL
#     echo " Configuration du banner DOCKER - ANSIBLE - TERRAFORM..."
    
#     # Création du banner MOTD
#     cat > /etc/motd << 'EOF'
         ___  ____  _______ _________  
        / _ \/ __ \/ ___/ //_/ __/ _ \ 
       / // / /_/ / /__/ ,< / _// , _/ 
      /____/\____/\___/_/|_/___/_/|_|  
               ─────────────────       
         ___   _  _____________  __   ____  
        / _ | / |/ / __/  _/ _ )/ /  / __/  
       / __ |/    /\ \_/ // _  / /__/ _/    
      /_/ |_/_/|_/___/___/____/____/___/    
               ─────────────────            
       _____________  ___  ___   ________  ___  __  ___
      /_  __/ __/ _ \/ _ \/ _ | / __/ __ \/ _ \/  |/  /
       / / / _// , _/ , _/ __ |/ _// /_/ / , _/ /|_/ / 
      /_/ /___/_/|_/_/|_/_/ |_/_/  \____/_/|_/_/  /_/  
                                             by Nanda
 
═══════════════════════════════════════════════════
  🐳 Docker  |  📦 Ansible  |  🏗️  Terraform
  Environnement DevOps - Infrastructure as Code
═══════════════════════════════════════════════════
  Bienvenue sur votre machine DevOps !
  Hostname: $(hostname)
═══════════════════════════════════════════════════
EOF
      
      echo ""
      echo "✅ VM prête à l'emploi !"
      echo "Connectez-vous avec: vagrant ssh devops-allinone0505"
    SHELL
  end
end