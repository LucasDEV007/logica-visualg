Algoritmo "Procedimento Soma com Var A e B"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Mostra que parâmetros Var alteram as variáveis originais (x=4,y=8 vira x=5,y=10)
// Conceitos  : procedimento, passagem por referência (Var)
// Autor      : Lucas Ferreira
// Data       : 24/03/2026

Var
   x,y:inteiro
   procedimento soma(var a,b:inteiro)
   inicio
   a<-a+1
   b<-b+2
   escreval("o valor de a = " , a)
   escreval("o valor de b = " , b)
   escreval(" a soma entre a e b é = " , a+b)
   fimprocedimento
Inicio
       x<-4
       y<-8
       soma(x,y)
       escreval(" o valor de x = " , x)
       escreval(" o valor de y = " , y)

Fimalgoritmo
