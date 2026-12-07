#!/bin/bash

echo "=== CALCULADORA ==="
read -p "Digite o primeiro número: " num1
read -p "Digite a operação (+, -, *, /): " operacao
read -p "Digite o segundo número: " num2

if ! [[ "$num1" =~ ^-?[0-9]+([.][0-9]+)?$ && "$num2" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
  echo "Erro: digite números válidos."
  exit 1
fi

if [ "$operacao" = "/" ] && awk -v n="$num2" 'BEGIN { exit (n == 0 ? 0 : 1) }'; then
  echo "Erro: não é possível dividir por zero."
  exit 1
fi

resultado=$(awk -v a="$num1" -v op="$operacao" -v b="$num2" 'BEGIN {
  if (op == "+") r = a + b;
  else if (op == "-") r = a - b;
  else if (op == "*") r = a * b;
  else if (op == "/") r = a / b;
  else { print "Operação inválida."; exit 1; }
  printf "%.2f\n", r;
}') || exit 1

echo "Resultado: $resultado"
