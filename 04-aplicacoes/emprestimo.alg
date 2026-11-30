Algoritmo "Emprestimo"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Simula um empréstimo com juros fixos de 20% dividido em parcelas
// Conceitos  : cálculo de juros, validação de entrada, decisão
// Autor      : Lucas Ferreira
// Data       : 20/03/2026

Var
   Emprestimo, ValorComJuros, Valor, Juros_total, Valor_final: Real
   Parcelas: Inteiro
Inicio
      // ValorComJuros = valor emprestado + 20%
      // Cada parcela = ValorComJuros dividido pelo número de parcelas
      Escreval(" Qual o valor do emprestimo? R$")
      Leia(Emprestimo)
      Escreval(" Qual o numero de parcelas?")
      Leia(Parcelas)
      Se (Emprestimo <= 0) ou (Parcelas <= 0) entao
           Escreval(" O valor do emprestimo e o numero de parcelas devem ser maiores que zero.")
      Senao
           ValorComJuros <- (Emprestimo*120)/100
           Valor <- ValorComJuros/Parcelas
           Escreval(" Vai ser ", Parcelas, " parcelas de ", Valor, " R$")
           Juros_total <- ValorComJuros - Emprestimo
           Escreval(" Foram ", Juros_total, " R$ de juro")
           Valor_final <- ValorComJuros
           Escreval(" Valor final do emprestimo foi de R$ ", Valor_final)
      FimSe

Fimalgoritmo
