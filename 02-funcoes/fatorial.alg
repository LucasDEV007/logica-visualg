Algoritmo "Fatorial"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Calcula o fatorial de um número com uma função
// Conceitos  : função, laço Para, validação de entrada
// Autor      : Lucas Ferreira
// Data       : 31/03/2026

Var
   N,F:Inteiro

   Funcao Fatorial(V:Inteiro):Inteiro
   Var
   C,R:Inteiro
   Inicio
   R<-1
   Para C<- 1 ate v faca
        R<-R*C
   FimPara
    Retorne R
   FimFuncao

Inicio
      Escreval("Digite um número:")
      Leia(N)
      Se (N < 0) entao
         Escreval("O fatorial não existe para números negativos.")
      Senao
         F<-Fatorial(N)
         Escreval("O valor ", N , " ! é igual a ", F)
      FimSe


Fimalgoritmo
