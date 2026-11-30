Algoritmo "Aproveitamento do Aluno"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Calcula a média de duas notas e classifica o aproveitamento de A a F
// Conceitos  : decisões aninhadas, média
// Autor      : Lucas Ferreira
// Data       : 20/03/2026

Var
   N1, N2, M: Real
   NOTA: Caractere
Inicio
      EscrevaL("Digite sua primeira nota: ")
      Leia(N1)
      EscrevaL("Digite sua segunda nota: ")
      Leia(N2)
      M <- (N1 + N2)/2
      // Só o limite inferior é testado: cada Senao já exclui as faixas acima
      Se(M >=9) entao
           NOTA <- "A"
      Senao
           Se(M >=8) entao
                NOTA <- "B"
           Senao
                Se(M >=7) entao
                     NOTA <- "C"
                Senao
                     Se(M >=6) entao
                          NOTA <- "D"
                     Senao
                          Se(M >=5) entao
                               NOTA <- "E"
                          Senao
                               NOTA <- "F"
                          Fimse
                     Fimse
                Fimse
           Fimse
      Fimse
      EscrevaL(" Sua media é: ",M)
      EscrevaL(" Seu aproveitamento é: ",NOTA)

Fimalgoritmo
