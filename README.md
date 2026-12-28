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

## Atualizações

O app olha esta página de tempos em tempos e baixa a versão nova sozinho. Quem escolhe a hora de reiniciar é você, e dá para mudar isso em Configurações, Sobre.

Antes de usar qualquer arquivo, ele confere uma assinatura que só nós conseguimos fazer, o tamanho e o código do arquivo. Se algo não bater, nada é instalado. Nenhum dado seu vai junto na consulta.

Um instalador antigo que ficou guardado também procura a versão nova antes de começar. Suas conversas e ajustes continuam no computador quando o app atualiza.

## Desinstalar

Configurações do Windows, Aplicativos, Staackyz AI, Desinstalar.
