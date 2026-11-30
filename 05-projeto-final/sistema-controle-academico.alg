Algoritmo "Sistema de Controle Academico"
// Disciplina : Linguagem e Lógica de Programação (UniAteneu)
// Descrição  : Menu para cadastrar, listar, pesquisar e atualizar estudantes, emitir boletim e gerar relatório da turma
// Conceitos  : vetores paralelos, funções, procedimentos, validação, menu
// Autor      : Lucas Ferreira
// Data       : 30/11/2026

var
   matricula:   vetor[1..30] de inteiro
   nome:        vetor[1..30] de caractere
   nota1:       vetor[1..30] de real
   nota2:       vetor[1..30] de real
   frequencia:  vetor[1..30] de real

   totalEstudantes: inteiro
   opcao:           inteiro

   LIMITE_ESTUDANTES: inteiro

// ===================== FUNCAO COM RETORNO: PESQUISAR =====================
// Retorna a POSICAO do estudante no vetor, ou -1 se nao encontrado
funcao pesquisarMatricula(matriculaBuscada: inteiro): inteiro
var
   i, indiceEncontrado: inteiro
inicio
   indiceEncontrado <- -1
   para i de 1 ate totalEstudantes faca
      se (matricula[i] = matriculaBuscada) entao
         indiceEncontrado <- i
      fimse
   fimpara
   retorne indiceEncontrado
fimfuncao

// ===================== FUNCAO COM RETORNO: CALCULAR MEDIA =====================
funcao calcularMedia(n1, n2: real): real
var
   media: real
inicio
   media <- (n1 + n2) / 2
   retorne media
fimfuncao

// ===================== FUNCAO COM RETORNO: DETERMINAR SITUACAO =====================
// A frequencia tem prioridade sobre a nota
funcao determinarSituacao(media, freq: real): caractere
var
   situacao: caractere
inicio
   se (freq < 75) entao
      situacao <- "Reprovado por frequencia"
   senao
      se (media >= 7) entao
         situacao <- "Aprovado"
      senao
         se (media >= 4) entao
            situacao <- "Recuperacao"
         senao
            situacao <- "Reprovado por nota"
         fimse
      fimse
   fimse
   retorne situacao
fimfuncao

// ===================== PROCEDIMENTO: MENU =====================
procedimento exibirMenu()
inicio
   escreval("")
   escreval("==========================================")
   escreval("   SISTEMA DE CONTROLE ACADEMICO")
   escreval("==========================================")
   escreval("1 - Cadastrar estudante")
   escreval("2 - Listar estudantes")
   escreval("3 - Pesquisar por matricula")
   escreval("4 - Atualizar notas e frequencia")
   escreval("5 - Emitir boletim individual")
   escreval("6 - Relatorio geral da turma")
   escreval("0 - Sair")
   escreval("==========================================")
   escreva("Escolha uma opcao: ")
fimprocedimento

// ===================== PROCEDIMENTO: CADASTRAR =====================
procedimento cadastrarEstudante()
var
   novaMatricula: inteiro
   novoNome: caractere
   n1, n2, freq: real
   indiceExistente: inteiro
inicio
   se (totalEstudantes >= LIMITE_ESTUDANTES) entao
      escreval("")
      escreval("Nao e possivel cadastrar: limite de ", LIMITE_ESTUDANTES, " estudantes atingido.")
   senao
      escreval("")
      escreval("--- Cadastro de estudante ---")

      escreva("Matricula (numero): ")
      leia(novaMatricula)

      indiceExistente <- pesquisarMatricula(novaMatricula)

      se (indiceExistente <> -1) entao
         escreval("")
         escreval("Ja existe um estudante cadastrado com esta matricula. Cadastro cancelado.")
      senao
         escreva("Nome: ")
         leia(novoNome)

         // Validacao da nota 1
         n1 <- -1
         enquanto (n1 < 0) ou (n1 > 10) faca
            escreva("Nota 1 (0 a 10): ")
            leia(n1)
            se (n1 < 0) ou (n1 > 10) entao
               escreval("Nota invalida! Digite um valor entre 0 e 10.")
            fimse
         fimenquanto

         // Validacao da nota 2
         n2 <- -1
         enquanto (n2 < 0) ou (n2 > 10) faca
            escreva("Nota 2 (0 a 10): ")
            leia(n2)
            se (n2 < 0) ou (n2 > 10) entao
               escreval("Nota invalida! Digite um valor entre 0 e 10.")
            fimse
         fimenquanto

         // Validacao da frequencia
         freq <- -1
         enquanto (freq < 0) ou (freq > 100) faca
            escreva("Frequencia (0 a 100): ")
            leia(freq)
            se (freq < 0) ou (freq > 100) entao
               escreval("Frequencia invalida! Digite um valor entre 0 e 100.")
            fimse
         fimenquanto

         totalEstudantes <- totalEstudantes + 1
         matricula[totalEstudantes]  <- novaMatricula
         nome[totalEstudantes]       <- novoNome
         nota1[totalEstudantes]      <- n1
         nota2[totalEstudantes]      <- n2
         frequencia[totalEstudantes] <- freq

         escreval("")
         escreval("Estudante cadastrado com sucesso!")
      fimse
   fimse
fimprocedimento

// ===================== PROCEDIMENTO: LISTAR =====================
procedimento listarEstudantes()
var
   i: inteiro
inicio
   escreval("")
   escreval("--- Lista de estudantes ---")

   se (totalEstudantes = 0) entao
      escreval("Nenhum estudante cadastrado.")
   senao
      para i de 1 ate totalEstudantes faca
         escreval("Matricula: ", matricula[i], " | Nome: ", nome[i], " | Nota1: ", nota1[i], " | Nota2: ", nota2[i], " | Frequencia: ", frequencia[i], "%")
      fimpara
   fimse
fimprocedimento

// ===================== PROCEDIMENTO: PESQUISAR POR MATRICULA =====================
procedimento pesquisarPorMatricula()
var
   matriculaBuscada: inteiro
   indice: inteiro
inicio
   escreval("")
   escreval("--- Pesquisa por matricula ---")
   escreva("Digite a matricula: ")
   leia(matriculaBuscada)

   indice <- pesquisarMatricula(matriculaBuscada)

   se (indice = -1) entao
      escreval("")
      escreval("Estudante nao encontrado.")
   senao
      escreval("")
      escreval("Estudante encontrado:")
      escreval("Matricula: ", matricula[indice])
      escreval("Nome: ", nome[indice])
      escreval("Nota1: ", nota1[indice])
      escreval("Nota2: ", nota2[indice])
      escreval("Frequencia: ", frequencia[indice], "%")
   fimse
fimprocedimento

// ===================== PROCEDIMENTO: ATUALIZAR =====================
procedimento atualizarEstudante()
var
   matriculaBuscada: inteiro
   indice: inteiro
   n1, n2, freq: real
inicio
   escreval("")
   escreval("--- Atualizar notas e frequencia ---")
   escreva("Digite a matricula do estudante: ")
   leia(matriculaBuscada)

   indice <- pesquisarMatricula(matriculaBuscada)

   se (indice = -1) entao
      escreval("")
      escreval("Estudante nao encontrado. Nada foi atualizado.")
   senao
      escreval("Estudante encontrado: ", nome[indice])
      escreval("(A matricula e o nome serao mantidos)")

      n1 <- -1
      enquanto (n1 < 0) ou (n1 > 10) faca
         escreva("Nova nota 1 (0 a 10): ")
         leia(n1)
         se (n1 < 0) ou (n1 > 10) entao
            escreval("Nota invalida! Digite um valor entre 0 e 10.")
         fimse
      fimenquanto

      n2 <- -1
      enquanto (n2 < 0) ou (n2 > 10) faca
         escreva("Nova nota 2 (0 a 10): ")
         leia(n2)
         se (n2 < 0) ou (n2 > 10) entao
            escreval("Nota invalida! Digite um valor entre 0 e 10.")
         fimse
      fimenquanto

      freq <- -1
      enquanto (freq < 0) ou (freq > 100) faca
         escreva("Nova frequencia (0 a 100): ")
         leia(freq)
         se (freq < 0) ou (freq > 100) entao
            escreval("Frequencia invalida! Digite um valor entre 0 e 100.")
         fimse
      fimenquanto

      // matricula[indice] e nome[indice] NAO sao alterados
      nota1[indice]      <- n1
      nota2[indice]      <- n2
      frequencia[indice] <- freq

      escreval("")
      escreval("Dados atualizados com sucesso!")
   fimse
fimprocedimento

// ===================== PROCEDIMENTO: BOLETIM INDIVIDUAL =====================
procedimento emitirBoletim()
var
   matriculaBuscada: inteiro
   indice: inteiro
   media: real
   situacao: caractere
inicio
   escreval("")
   escreval("--- Boletim individual ---")

   se (totalEstudantes = 0) entao
      escreval("Nao ha estudantes cadastrados. Boletim indisponivel.")
   senao
      escreva("Digite a matricula do estudante: ")
      leia(matriculaBuscada)

      indice <- pesquisarMatricula(matriculaBuscada)

      se (indice = -1) entao
         escreval("")
         escreval("Estudante nao encontrado.")
      senao
         media <- calcularMedia(nota1[indice], nota2[indice])
         situacao <- determinarSituacao(media, frequencia[indice])

         escreval("")
         escreval("--- Boletim ---")
         escreval("Matricula: ", matricula[indice])
         escreval("Nome: ", nome[indice])
         escreval("Nota 1: ", nota1[indice])
         escreval("Nota 2: ", nota2[indice])
         escreval("Frequencia: ", frequencia[indice], "%")
         escreval("Media: ", media)
         escreval("Situacao academica: ", situacao)
      fimse
   fimse
fimprocedimento

// ===================== PROCEDIMENTO: RELATORIO GERAL =====================
procedimento gerarRelatorio()
var
   i: inteiro
   media: real
   situacao: caractere
   somaMedias: real
   mediaTurma: real
   qtdAprovado, qtdRecuperacao, qtdReprovadoNota, qtdReprovadoFrequencia: inteiro
inicio
   escreval("")
   escreval("--- Relatorio geral da turma ---")

   se (totalEstudantes = 0) entao
      escreval("Nao ha estudantes cadastrados. O relatorio nao pode ser calculado.")
   senao
      somaMedias <- 0
      qtdAprovado <- 0
      qtdRecuperacao <- 0
      qtdReprovadoNota <- 0
      qtdReprovadoFrequencia <- 0

      para i de 1 ate totalEstudantes faca
         media <- calcularMedia(nota1[i], nota2[i])
         situacao <- determinarSituacao(media, frequencia[i])

         somaMedias <- somaMedias + media

         se (situacao = "Aprovado") entao
            qtdAprovado <- qtdAprovado + 1
         senao
            se (situacao = "Recuperacao") entao
               qtdRecuperacao <- qtdRecuperacao + 1
            senao
               se (situacao = "Reprovado por nota") entao
                  qtdReprovadoNota <- qtdReprovadoNota + 1
               senao
                  qtdReprovadoFrequencia <- qtdReprovadoFrequencia + 1
               fimse
            fimse
         fimse
      fimpara

      mediaTurma <- somaMedias / totalEstudantes

      escreval("Total de estudantes: ", totalEstudantes)
      escreval("Media das medias da turma: ", mediaTurma)
      escreval("Aprovados: ", qtdAprovado)
      escreval("Em recuperacao: ", qtdRecuperacao)
      escreval("Reprovados por nota: ", qtdReprovadoNota)
      escreval("Reprovados por frequencia: ", qtdReprovadoFrequencia)
   fimse
fimprocedimento

// ===================== PROGRAMA PRINCIPAL =====================
inicio
   totalEstudantes <- 0
   LIMITE_ESTUDANTES <- 15
   opcao <- -1

   enquanto (opcao <> 0) faca
      exibirMenu()
      leia(opcao)

      escolha opcao
         caso 1
            cadastrarEstudante()
         caso 2
            listarEstudantes()
         caso 3
            pesquisarPorMatricula()
         caso 4
            atualizarEstudante()
         caso 5
            emitirBoletim()
         caso 6
            gerarRelatorio()
         caso 0
            escreval("")
            escreval("Encerrando o programa. Ate logo!")
         outrocaso
            escreval("")
            escreval("Opcao invalida! Escolha uma opcao do menu.")
      fimescolha
   fimenquanto
fimalgoritmo
