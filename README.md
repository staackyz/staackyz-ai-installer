# Staackyz AI

Suas conversas, seu código e seus bots com as IAs que você já assina, em um app só. E o Ameixa, que te faz companhia na tela.

![O Ameixa montando o Staackyz AI no instalador](ameixa.png)

## Instalar no Windows

1. Baixe o [instalador mais novo](../../releases/latest/download/Instalar-Staackyz-AI.exe).
2. Abra o arquivo e clique em **Instalar**. O Ameixa cuida do resto.
3. Cole a sua chave de acesso quando o app abrir.

Funciona no Windows 10 e 11 de 64 bits e não pede senha de administrador.

### O Windows vai avisar

Na primeira vez deve aparecer uma tela azul dizendo que o Windows protegeu o computador. Isso acontece porque o instalador ainda não tem um certificado pago, então o Windows não sabe de quem ele é. Se você baixou nesta página, clique em **Mais informações** e em **Executar assim mesmo**.

Para conferir antes, cada versão mostra em [Releases](../../releases) o código SHA-256 do arquivo. No PowerShell:

```powershell
Get-FileHash "Instalar-Staackyz-AI.exe"
```

## No terminal, em Linux, Mac e servidores

As mesmas conversas e as mesmas IAs, sem janela. Serve para o seu computador e para um servidor por SSH.

```sh
curl -fsSL https://raw.githubusercontent.com/staackyz/staackyz-ai-installer/main/terminal.sh | sh
```

Depois entre na pasta do projeto e escreva `staackyz`. Na primeira vez ele mostra o código do computador e pede a sua chave de acesso. Cada computador tem o seu código, então um servidor precisa de uma chave própria.

| Comando                | O que faz                                               |
| ---------------------- | ------------------------------------------------------- |
| `staackyz`             | Abre a conversa na pasta em que você está               |
| `staackyz -c`          | Segue a última conversa da pasta                        |
| `staackyz -p "pedido"` | Responde e sai, bom para scripts                        |
| `staackyz conectar`    | Entra em uma assinatura ou guarda a chave de um serviço |
| `staackyz atualizar`   | Instala a versão mais nova                              |

Tudo fica na sua pasta de usuário e não pede senha de administrador. Num servidor, abra dentro do `tmux`, assim o trabalho segue mesmo se a conexão cair.

As chaves dos serviços ficam cifradas no disco e só o seu usuário lê os arquivos. Quem consegue entrar como você no servidor também consegue usá-las, então prefira um usuário só seu.

Para tirar, apague `~/.local/share/staackyz` e `~/.local/bin/staackyz`. Suas conversas ficam em `~/.staackyz`.

## Atualizações

No terminal ele avisa quando sai uma versão, e quem instala é você, com `staackyz atualizar`.

O app olha esta página de tempos em tempos e baixa a versão nova sozinho. Quem escolhe a hora de reiniciar é você, e dá para mudar isso em Configurações, Sobre.

Antes de usar qualquer arquivo, ele confere uma assinatura que só nós conseguimos fazer, o tamanho e o código do arquivo. Se algo não bater, nada é instalado. Nenhum dado seu vai junto na consulta.

Um instalador antigo que ficou guardado também procura a versão nova antes de começar. Suas conversas e ajustes continuam no computador quando o app atualiza.

## Desinstalar

Configurações do Windows, Aplicativos, Staackyz AI, Desinstalar.
