# 🔐 Desafio DIO — Ataques de Força Bruta com Medusa e Kali Linux

![Kali Linux](https://img.shields.io/badge/Kali_Linux-557C94?style=for-the-badge&logo=kali-linux&logoColor=white)
![VirtualBox](https://img.shields.io/badge/VirtualBox-183A61?style=for-the-badge&logo=virtualbox&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)

## 📋 Descrição

Este repositório documenta a implementação de um laboratório de **auditoria de segurança ofensiva** utilizando **Kali Linux** e a ferramenta **Medusa** contra ambientes vulneráveis (**Metasploitable 2** e **DVWA**). O objetivo é simular cenários reais de ataques de força bruta, documentar os processos técnicos e propor medidas de mitigação.

> ⚠️ **Aviso legal:** Todo o conteúdo aqui documentado foi executado em ambiente **controlado e isolado** (rede host-only no VirtualBox), com fins exclusivamente educacionais. Nunca utilize estas técnicas em sistemas sem autorização explícita.

---

## 🖥️ Ambiente Utilizado

| Componente | Descrição |
|---|---|
| **Hipervisor** | VirtualBox 7.x |
| **Atacante** | Kali Linux 2024.x — IP: `192.168.56.10` |
| **Alvo 1** | Metasploitable 2 — IP: `192.168.56.101` |
| **Alvo 2** | DVWA (rodando em VM separada ou na Metasploitable) — IP: `192.168.56.102` |
| **Rede** | Host-only (`192.168.56.0/24`) |

### Configuração da Rede Host-Only

1. No VirtualBox: **Arquivo → Gerenciador de Rede → Redes Host-Only**
2. Criar rede `vboxnet0` com IP `192.168.56.1/24`
3. Configurar cada VM para usar essa rede como **Adaptador 1**
4. Verificar conectividade:

```bash
# No Kali
ip a
ping -c 3 192.168.56.101
