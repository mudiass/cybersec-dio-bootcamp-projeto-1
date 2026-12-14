# 🔐 Auditoria de Segurança: Simulação de Ataques Brute Force com Kali Linux e Medusa

## 📌 Sobre o Projeto

Este projeto tem como objetivo estudar e demonstrar, em um ambiente controlado de laboratório, como funcionam os ataques de força bruta (*Brute Force*) e *Password Spraying*, utilizando o Kali Linux e a ferramenta Medusa.

A proposta é realizar simulações em máquinas virtuais vulneráveis, analisar os resultados obtidos e compreender como essas técnicas podem comprometer serviços e aplicações quando não existem mecanismos adequados de proteção.

O projeto foi desenvolvido como parte dos desafios práticos da formação de **Cibersegurança do Zero à Prática**, da Digital Innovation One (DIO), em parceria com o Santander.

## 🎯 Objetivos

- Compreender o funcionamento dos ataques de força bruta.
- Conhecer a ferramenta Medusa e suas aplicações em auditorias de segurança.
- Simular tentativas de autenticação em serviços FTP, SMB e aplicações web.
- Identificar riscos relacionados ao uso de senhas fracas.
- Entender o funcionamento do Password Spraying.
- Analisar vulnerabilidades e propor medidas de mitigação.
- Documentar os procedimentos e resultados utilizando boas práticas de documentação técnica.

## 🛠️ Tecnologias e Ferramentas

| Ferramenta | Finalidade |
|---|---|
| Kali Linux | Sistema operacional utilizado para auditoria de segurança. |
| Medusa | Ferramenta para testes de autenticação e simulação de força bruta. |
| Metasploitable 2 | Máquina virtual intencionalmente vulnerável. |
| DVWA | Aplicação web vulnerável para estudos de segurança. |
| VirtualBox | Virtualização dos ambientes de laboratório. |
| Nmap | Identificação de hosts e serviços disponíveis na rede. |
| GitHub | Versionamento e documentação do projeto. |

## 🖥️ Arquitetura do Laboratório

O ambiente proposto utiliza duas máquinas virtuais isoladas por uma rede Host-Only no VirtualBox.

**Máquina atacante:**
- Sistema: Kali Linux.
- Ferramenta principal: Medusa.
- Finalidade: executar testes controlados de segurança.

**Máquina de destino:**
- Sistema: Metasploitable 2.
- Serviços: FTP e SMB.
- Finalidade: disponibilizar serviços vulneráveis para experimentação.

**Aplicação web:**
- DVWA (Damn Vulnerable Web Application).
- Finalidade: estudar vulnerabilidades de autenticação em formulários web.

> ⚠️ Todos os testes devem ser realizados exclusivamente em ambientes próprios, autorizados e isolados. Não utilize as técnicas deste projeto contra sistemas de terceiros.

## 🧪 Cenários de Teste

### 1. Ataque de força bruta em FTP

O primeiro cenário consiste em estudar como funciona um ataque de força bruta contra um serviço FTP.

**Objetivos:**
- Identificar o serviço FTP disponível.
- Compreender o processo de autenticação.
- Utilizar o Medusa para simular tentativas com credenciais de laboratório.
- Observar como senhas fracas podem comprometer um serviço.

**Resultados:**

- Status: [Script implementado]
- Serviço analisado: FTP.
- Evidências: `images/ftp/`

**Execução:**

```bash
bash scripts/teste-ftp.sh -h <ip-alvo>
```

### 2. Automação de tentativas em formulário web (DVWA)

Neste cenário, será utilizada a aplicação DVWA para estudar tentativas automatizadas de autenticação em formulários web.

**Objetivos:**
- Compreender o funcionamento da autenticação web.
- Identificar riscos de tentativas repetitivas de login.
- Observar como aplicações vulneráveis respondem a tentativas de autenticação.
- Analisar mecanismos de proteção contra força bruta.

**Resultados:**

- Status: [Script implementado]
- Aplicação: DVWA.
- Evidências: `images/dvwa/`

**Execução:**

Instale a dependência e execute o teste a partir da raiz do projeto:

```bash
python3 -m pip install requests
python3 scripts/teste_dvwa.py --url http://<ip-alvo>/dvwa/
```

### 3. Password Spraying em SMB

O terceiro cenário aborda o conceito de Password Spraying, técnica que consiste em testar uma senha comum contra diferentes contas de usuário.

**Objetivos:**
- Compreender a diferença entre Brute Force e Password Spraying.
- Estudar a enumeração de usuários em ambientes de laboratório.
- Avaliar os riscos de utilização de senhas previsíveis.
- Identificar possíveis falhas nos mecanismos de autenticação SMB.

**Resultados:**

- Status: [Script implementado]
- Serviço analisado: SMB.
- Evidências: `images/smb/`

**Execução:**

```bash
bash scripts/teste-smb.sh -h <ip-alvo> -p password
```

## ▶️ Execução do conjunto de testes

O script automatiza o reconhecimento com Nmap e executa os três cenários:

```bash
bash scripts/executar-testes.sh -t <ip-alvo> -d http://<ip-alvo>/dvwa/
```

Os resultados serão registrados em `docs/`. Registre manualmente as capturas em `images/ambiente/`,
`images/ftp/`, `images/dvwa/` e `images/smb/`. Os testes unitários do formulário DVWA podem ser
executados com:

```bash
python3 -m unittest discover -s tests -v
```

## 📚 Conceitos Estudados

**Brute Force**

Técnica que consiste em realizar diversas tentativas de autenticação utilizando diferentes combinações de credenciais até encontrar uma combinação válida.

**Password Spraying**

Técnica que testa uma senha específica ou um pequeno conjunto de senhas contra várias contas, buscando evitar bloqueios provocados por muitas tentativas em uma única conta.

**Enumeração de usuários**

Processo de identificação de contas existentes em um sistema ou serviço, podendo auxiliar na análise de riscos de autenticação.

**Wordlist**

Arquivo contendo uma lista de palavras ou senhas utilizadas em testes de segurança.

**Medusa**

Ferramenta de auditoria de autenticação que permite realizar testes controlados em diferentes serviços de rede.

## 🛡️ Medidas de Prevenção e Mitigação

Durante os estudos, são consideradas as seguintes recomendações para reduzir os riscos relacionados aos ataques de força bruta:

1. Utilizar senhas fortes, longas e exclusivas.
2. Implementar autenticação multifator (MFA).
3. Configurar limites de tentativas de autenticação.
4. Aplicar mecanismos de bloqueio temporário de contas.
5. Monitorar registros de autenticação e atividades suspeitas.
6. Implementar políticas de segurança para gerenciamento de credenciais.
7. Restringir o acesso aos serviços de rede conforme a necessidade.
8. Desabilitar serviços e protocolos que não estejam sendo utilizados.

## 📸 Evidências do Projeto

As capturas de tela serão organizadas conforme os cenários realizados.

```text
cybersecurity-bruteforce-lab/
│
├── README.md
│
├── wordlists/
│   └── README.md
│
├── scripts/
│   ├── executar-testes.sh
│   ├── teste-ftp.sh
│   ├── teste-smb.sh
│   └── teste_dvwa.py
│
├── tests/
│   └── test_dvwa.py
│
├── images/
│   ├── ambiente/
│   ├── ftp/
│   ├── dvwa/
│   └── smb/
│
└── docs/
    └── resultados.md
```

## 📊 Resultados e Considerações Finais

O desenvolvimento deste laboratório permite compreender, de maneira prática, como vulnerabilidades relacionadas à autenticação podem representar riscos para a segurança de sistemas e redes.

Além de estudar ferramentas utilizadas em auditorias de segurança, o projeto busca desenvolver uma visão preventiva, demonstrando a importância de políticas de senhas, monitoramento, controle de acesso e mecanismos adicionais de autenticação.

A documentação dos experimentos permitirá registrar os procedimentos realizados, as vulnerabilidades identificadas e as recomendações de segurança aplicáveis a cada cenário.

**Status do projeto:** Em desenvolvimento.

## 👨‍💻 Autor

**Murillo Dias Caetano**

Estudante de Sistemas de Informação | Desenvolvedor em formação | Interesse em Cibersegurança e Segurança da Informação.

- GitHub: https://github.com/mudiass
- LinkedIn: https://www.linkedin.com/in/mudias-dev/

---

*Projeto desenvolvido para fins educacionais, em ambiente controlado, como parte da formação de Cibersegurança da DIO.*
