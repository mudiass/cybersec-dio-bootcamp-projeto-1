# Registro dos resultados

> Execute os testes somente em ambientes próprios e autorizados.

## Ambiente

- Data:
- Kali Linux:
- IP do alvo:
- URL do DVWA:
- Rede:

## FTP

- Comando: `bash scripts/teste-ftp.sh -h <ip-alvo>`
- Resultado:
- Evidência:
- Observações:

## DVWA

- Comando: `python3 scripts/teste_dvwa.py --url <url-dvwa>`
- Resultado:
- Evidência:
- Observações:

## SMB / Password Spraying

- Comando: `bash scripts/teste-smb.sh -h <ip-alvo> -p <senha-comum>`
- Resultado:
- Evidência:
- Observações:

## Mitigação

- Senhas utilizadas no laboratório devem ser substituídas por senhas fortes.
- MFA deve ser habilitado nos serviços suportados.
- Limites de autenticação e bloqueio temporário devem ser configurados.
- Tentativas suspeitas devem gerar alertas nos registros de autenticação.
