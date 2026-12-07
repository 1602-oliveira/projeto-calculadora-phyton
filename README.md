# projeto-calculadora-phyton
# Projeto Calculadora em Python e Shell Script

## Sobre o projeto

Este projeto foi desenvolvido como atividade prática de programação. Ele consiste em uma calculadora que realiza operações matemáticas básicas utilizando Python e Shell Script.

## Arquivos do projeto

- `calculadora.py`: código desenvolvido em Python.
- `calculadora.sh`: script desenvolvido em Shell Script.

## Funcionalidades

A calculadora realiza quatro operações matemáticas:

- Adição (+)
- Subtração (-)
- Multiplicação (*)
- Divisão (/)

O programa também verifica se os números informados são válidos e impede a divisão por zero.

## Como executar o arquivo Python

1. Abra o terminal na pasta onde está o arquivo.
2. Execute o comando:

   `python3 calculadora.py`

3. Informe os números e a operação desejada.

## Como executar o arquivo Shell Script

1. Abra o terminal na pasta do projeto.
2. Configure as permissões:

   `chmod 744 calculadora.sh`

3. Execute o arquivo:

   `./calculadora.sh`

## Explicação do código Python

O programa utiliza a função `calcular()` para executar as operações matemáticas.

Primeiro, recebe dois números e a operação desejada por meio da função `input()`.

Depois, utiliza estruturas condicionais (`if` e `elif`) para identificar qual operação deve ser realizada.

A estrutura `try` e `except` permite tratar entradas inválidas. Também existe uma verificação para impedir a divisão por zero.

Por fim, o resultado é apresentado na tela utilizando `print()`.

## Tecnologias utilizadas

- Python 3
- Shell Script (Bash)
- GitHub
