Algoritmo "Meu primeiro código"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Primeiro programa: cumprimenta o usuário e calcula a média entre duas somas
// Conceitos  : entrada e saída, variáveis, operações aritméticas
// Autor      : Lucas Ferreira
// Data       : 24/03/2026
  var
  N1,N2,N3,N4,S1,S2,M:Real
  Nome: Caractere
  MSG:Caractere
Inicio
  Escreva( "Digite o seu nome: ")
  Leia(Nome)
  Escreval("Muito Prazer ", Nome)
  Escreval(" Você me ajudaria a resolver uma equação? ")
  Leia(MSG)
  Escreval(" Informe um número: ")
  Leia(N1)
  Escreval (" Informe outro número: ")
  Leia (N2)
  S1<- N1 + N2
  Escreval(" Informe outro número: ")
  Leia(N3)
  Escreval(" Informe outro número: ")
  Leia(N4)
  S2<- N3 + N4
  M<- (S1 + S2)/2
  Escreval(" A média entre: ",S1, " e ",S2, " é igual a ", M)
  
  

Fimalgoritmo
