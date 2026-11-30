Algoritmo "Matriz Identidade"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Gera e mostra a matriz identidade 4x4
// Conceitos  : matriz, laços aninhados, condição i = j
// Autor      : Lucas Ferreira
// Data       : 08/04/2026

Var
   mID:Vetor[1..4,1..4] de Inteiro
   i,j:Inteiro
Inicio
      Para i<-1 ate 4 faca
          Para j<-1 ate 4 faca
              Se(i=j) entao
                mID[i,j]<-1
              Senao
                mID[i,j]<-0
              FimSe
          FimPara
      FimPara
      
      Para i<-1 ate 4 faca
          Para j<-1 ate 4 faca
              Escreva(mID[i,j]:4)
          FimPara
          Escreval()
      FimPara


Fimalgoritmo
