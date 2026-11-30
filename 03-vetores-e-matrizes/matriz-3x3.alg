Algoritmo "Matriz 3x3"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Lê uma matriz 3x3 e mostra os valores pares entre chaves
// Conceitos  : matriz, laços aninhados, resto da divisão (%)
// Autor      : Lucas Ferreira
// Data       : 07/04/2026
Var
   Mat:Vetor [1..3,1..3] de inteiro
   l,c:Inteiro
Inicio
      Para l<-1 ate 3 faca
          Para c<-1 ate 3 faca
               Escreval("Digite o valor da posição: [" , l , ",", c , "]")
               Leia(Mat[l,c])
          FimPara
      FimPara
      Para l<-1 ate 3 faca
          Para c<-1 ate 3 faca
          Se(Mat[l,c]%2=0) entao
             Escreva("{",Mat[l,c]:3,"}")
          Senao
              Escreva(Mat[l,c]:3)
          FimSe
          FimPara
          Escreval()
      FimPara


Fimalgoritmo
