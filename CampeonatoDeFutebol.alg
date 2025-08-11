algoritmo "Campeonato de Futebol"
// Autor : Kr4wd3k
// Data : 24/05/2016
var
   C, T: Inteiro
   Time: vetor[1..4] de Caractere
inicio
      EscrevaL("---------------------")
      EscrevaL("Campeonato de Futebol")
      EscrevaL("---------------------")
      Para C <- 1 ate 4 faca
           Escreva("Digite o nome do ", C, "o. time: ")
           Leia(Time[C])
      FimPara
      LimpaTela
      EscrevaL("------------------")
      EscrevaL("Tabela de Partidas")
      EscrevaL("------------------")
      Para C <- 1 ate 4 faca
           Para T <- 1 ate 4 faca
                Se (Time[C] <> Time[T]) entao
                   EscrevaL(Time[C]:16, "[] x []   ", Time[T])
                FimSe
           FimPara
      FimPara

fimalgoritmo
