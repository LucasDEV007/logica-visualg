Algoritmo "Ordenacao de Valores"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Ordena 4 números em ordem crescente (ordenação por trocas, complexidade O(n²))
// Conceitos  : vetor, laços aninhados, troca com variável auxiliar
// Autor      : Lucas Ferreira
// Data       : 07/04/2026

Var
   i,j,aux:inteiro
   vet:vetor[1..4] de inteiro
Inicio
       Para i<-1 ate 4 faca
           Escreval("Digite um número: ")
           Leia(vet[i])
       FimPara
       
       Para i<-1 ate 3 faca
           Para j<-i+1 ate 4 faca
               Se(vet[i]>vet[j]) entao
                  aux<-vet[i]
                  vet[i]<-vet[j]
                  vet[j]<-aux
               FimSe
           FimPara
       FimPara
       
       Para i<- 1 ate 4 faca
           Escreval(" { ", vet[i] , " } ")
       FimPara


Fimalgoritmo
