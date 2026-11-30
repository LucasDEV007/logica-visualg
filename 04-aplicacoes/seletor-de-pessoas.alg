Algoritmo "Seletor de Pessoas"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Conta homens castanhos com 18 anos ou mais e mulheres loiras entre 25 e 30 anos
// Conceitos  : laço Repita, procedimento, contadores, decisões compostas
// Autor      : Lucas Ferreira
// Data       : 24/03/2026


Var
   S,R:Caractere
   N,H,M,C:Inteiro
   Procedimento Topo()
   Inicio
       LimpaTela
      Escreval("==================")
      Escreval("Seletor De Pessoas")
      Escreval("==================")

      FimProcedimento

   

Inicio
      H<-0
      M<-0
      Repita
       Topo()
      Escreval("Qual o sexo? [M/F]")
      Leia(S)
      Escreval("Qual a Idade?")
      Leia(N)
      Escreval("Qual a cor do cabelo?")
      Escreval("=====================")
      Escreval("[1] Preto")
      Escreval("[2] Castanho")
      Escreval("[3] Loiro")
      Escreval("[4] Ruivo")
      Leia(C)
       Se (S="M") e (N>=18) e (C=2)   entao
           H<- H+1
         
       Senao
            Se (S="F") e (N>=25) e (N<=30) e (C=3)   entao
                M<- M+1
            FimSe
       FimSe
       Escreval("Quer Continuar?[S/N]")
       Leia(R)
       Ate(R="N")
       

      Escreval("---------------")
      Escreval("Resultado Final")
      Escreval("---------------")
      Escreval("Total de homens com 18 anos ou mais e cabelos castanhos: ", H)
      Escreval("Total de mulheres entre 25 e 30 anos e cabelos loiros: ", M)
      
      


Fimalgoritmo
