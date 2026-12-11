# Configuração da Rede Host-Only no VirtualBox

## Objetivo
Criar uma rede isolada entre as VMs (Kali Linux e Metasploitable 2) para que os testes de segurança não afetem a rede real.

## Passo a Passo

### 1. Criar a rede host-only
1. Abra o VirtualBox
2. Menu **Arquivo → Gerenciador de Rede**
3. Aba **Redes Host-Only**
4. Clique em **Criar** (cria `vboxnet0`)
5. Configure:
   - **IPv4:** `192.168.56.1`
   - **Máscara:** `255.255.255.0`
   - **DHCP:** desabilitado (IPs fixos são mais previsíveis)
6. Aplicar

### 2. Configurar as VMs
Para cada VM (Kali e Metasploitable 2):
1. Selecione a VM → **Configurações → Rede**
2. **Adaptador 1:**
   - Habilitar
   - Modo: **Rede Host-Only**
   - Nome: `vboxnet0`
3. **Avançado → Tipo:** `Paravirtualized Network (virtio-net)` (opcional)
4. OK

### 3. Configurar IPs fixos dentro das VMs

**Kali Linux** (`/etc/network/interfaces` ou NetworkManager):
```bash
sudo nmcli con mod "Wired connection 1" ipv4.addresses 192.168.56.10/24
sudo nmcli con mod "Wired connection 1" ipv4.method manual
sudo nmcli con up "Wired connection 1"
