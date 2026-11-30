Algoritmo "Fibonacci"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Mostra os 10 primeiros termos da sequência de Fibonacci
// Conceitos  : função, passagem por referência (Var), laço Para
// Autor      : Lucas Ferreira
// Data       : 31/03/2026

Var
   T1,T2,T3,C:Inteiro

   // X e Y são alterados dentro da função (passagem por referência)
   Funcao Fibonacci(Var X,Y:Inteiro):Inteiro
   Var
   Z:Inteiro
   Inicio
         Z<-X+Y
         X<-Y
         Y<-Z
         Retorne Z
   FimFuncao

Inicio
      T1<-0
      T2<-1
      Escreval(T1)
      Escreval(T2)
      Para C <-3 ate 10 faca
      T3<-Fibonacci(T1,T2)
      Escreval(T3)
      FimPara



Fimalgoritmo
