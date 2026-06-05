# Job JCL com COBOL no TK5

Este projeto foi desenvolvido como prática de manipulação de arquivos em ambiente Mainframe utilizando **TK5**, **JCL**, **COBOL** e **SORT**.

A proposta do exercício era criar um job que ordenasse um arquivo de contas por agência, executasse um programa COBOL para processar os dados e exibisse estatísticas bancárias ao final da execução.

---

## Objetivo

O sistema realiza as seguintes etapas:

1. Lê um arquivo de contas bancárias;
2. Ordena o arquivo por agência;
3. Executa um programa COBOL;
4. Exibe os dados das contas;
5. Calcula o total de contas;
6. Calcula o saldo total;
7. Exibe o relatório final no SYSOUT.

---

## Ambiente utilizado

O projeto foi executado no ambiente **TK5**, utilizando o terminal **wx3270** para acesso ao TSO/ISPF.

Os arquivos foram editados no **VS Code** e transferidos para o TK5 usando a opção **File Transfer** do wx3270.

---

## Arquivos do projeto

| Arquivo | Descrição |
|---|---|
| `ESTAT99.cbl` | Programa COBOL responsável por ler o arquivo ordenado e gerar o relatório |
| `REGCONTA.cpy` | Copybook com o layout do registro de conta |
| `COMPCOB.jcl` | JCL responsável por compilar o programa COBOL |
| `JCONTAS.jcl` | JCL principal, responsável por ordenar o arquivo e executar o programa |
| `CONTAS.TXT` | Arquivo de entrada com os dados das contas bancárias |

---

## Observação sobre o programa

A versão final do programa COBOL utiliza o nome:

```txt
ESTAT99
