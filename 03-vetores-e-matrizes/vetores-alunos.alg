Algoritmo "Vetores Alunos"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Lê nome e duas notas de 4 alunos e mostra quantos ficaram acima da média da turma
// Conceitos  : vetores paralelos, laço Para, média
// Autor      : Lucas Ferreira
// Data       : 05/04/2026

Var
   nome:vetor[1..4] de caractere
   n1:vetor[1..4] de real
   n2:vetor[1..4] de real
   m:vetor[1..4] de real
   c:inteiro
   sm,tot,mt:real

Inicio
      sm<-0
      mt<-0
      para c<-1 ate 4 faca
      escreval("Aluno", c)
      escreval("Nome: ")
      leia(nome[c])
      escreval("Primeira nota: ")
      leia(n1[c])
      escreval("Segunda Nota: ")
      leia(n2[c])
      m[c]<-(n1[c] + n2[c])/2
      sm<-sm + m[c]
      fimpara
      tot<-sm/4
      limpatela
      escreval("Listagem dos alunos")
      escreval("-------------------")
      para c <-1 ate 4 faca
           escreval(nome[c]:15, m[c]:4:1)
           se(m[c] > tot) entao
           mt<-mt + 1
           fimse
      fimpara
      escreval("Alunos acima da média da turma (", tot:4:1, "): ", mt)

      
      


Fimalgoritmo
