algoritmo "Jogo da Velha"
// Autor : Kr4wd3k
// Data : 24/05/2016
var
   matriz: vetor[1..3, 1..3] de Caractere
   l, c, Jogada, totJogadas: Inteiro
   cVez: Caractere
   finalizado: Logico
   
Procedimento desenhar()
inicio
      LimpaTela
      Para l <- 1 ate 3 faca
           EscrevaL("+---+---+---+")
           Escreva("|  ")
           Para c <- 1 ate 3 faca
                Escreva(matriz[l, c])
                Escreva("|  ")
           FimPara
           EscrevaL()
      FimPara
      EscrevaL("+---+---+---+")
FimProcedimento

Procedimento Invalido()
inicio
      EscrevaL("##############")
      EscrevaL("Local Inválido")
      EscrevaL("##############")
FimProcedimento

Funcao probVencer(): Logico
var
final: Logico
x: Inteiro
inicio
      final <- falso
      //Diagonal principal
      Se (matriz[1, 1] = matriz[2, 2]) e (matriz[2, 2] = matriz[3, 3]) entao
         final <- verdadeiro
      FimSe
      //Diagonal oposta a principal
      Se (matriz[3, 1] = matriz[2, 2]) e (matriz[2, 2] = matriz[1, 3]) entao
         final <- verdadeiro
      FimSe
      //Ganhador na Horizontal
      Para x <- 1 ate 3 faca
         Se (matriz[x, 1] = matriz[x, 2]) e (matriz[x, 2] = matriz[x, 3]) entao
            Final <- verdadeiro
         FimSe
      FimPara
      //Ganhador na Vertical
      Para x <- 1 ate 3 faca
         Se (matriz[1, x] = matriz[2, x]) e (matriz[2, x] = matriz[3, x]) entao
            Final <- verdadeiro
         FimSe
      FimPara
      //Deu Velha
      Se (totJogadas = 9) entao
         final <- verdadeiro
      FimSe
      
      Retorne final
FimFuncao

Procedimento jCerta()
inicio
      Se (cVez = "X") entao
         cVez <- "O"
      senao
         cVez <- "X"
      FimSe
      desenhar()
      totJogadas <- totJogadas + 1
FimProcedimento


Procedimento pJogada(pJ: Inteiro)
inicio
      Escolha pJ
              Caso 1
                   Se (matriz[1, 1] = "X") ou (matriz[1, 1] = "O") entao
                      Invalido()
                   senao
                      matriz[1, 1] <- cVez
                      jCerta()
                   FimSe
              Caso 2
                   Se (matriz[1, 2] = "X") ou (matriz[1, 2] = "O") entao
                      Invalido()
                   senao
                      matriz[1, 2] <- cVez
                      jCerta()
                   FimSe
              Caso 3
                   Se (matriz[1, 3] = "X") ou (matriz[1, 3] = "O") entao
                      Invalido()
                   senao
                      matriz[1, 3] <- cVez
                      jCerta()
                   FimSe
              Caso 4
                   Se (matriz[2, 1] = "X") ou (matriz[2, 1] = "O") entao
                      Invalido()
                   senao
                      matriz[2, 1] <- cVez
                      jCerta()
                   FimSe
              Caso 5
                   Se (matriz[2, 2] = "X") ou (matriz[2, 2] = "O") entao
                      Invalido()
                   senao
                      matriz[2, 2] <- cVez
                      jCerta()
                   FimSe
              Caso 6
                   Se (matriz[2, 3] = "X") ou (matriz[2, 3] = "O") entao
                      Invalido()
                   senao
                      matriz[2, 3] <- cVez
                      jCerta()
                   FimSe
              Caso 7
                   Se (matriz[3, 1] = "X") ou (matriz[3, 1] = "O") entao
                      Invalido()
                   senao
                      matriz[3, 1] <- cVez
                      jCerta()
                   FimSe
              Caso 8
                   Se (matriz[3, 2] = "X") ou (matriz[3, 2] = "O") entao
                      Invalido()
                   senao
                      matriz[3, 2] <- cVez
                      jCerta()
                   FimSe
              Caso 9
                   Se (matriz[3, 3] = "X") ou (matriz[3, 3] = "O") entao
                      Invalido()
                   senao
                      matriz[3, 3] <- cVez
                      jCerta()
                   FimSe
        FimEscolha
FimProcedimento

inicio
      totJogadas <- 0
      cVez <- "X"
      matriz[1, 1] <- "1"
      matriz[1, 2] <- "2"
      matriz[1, 3] <- "3"
      matriz[2, 1] <- "4"
      matriz[2, 2] <- "5"
      matriz[2, 3] <- "6"
      matriz[3, 1] <- "7"
      matriz[3, 2] <- "8"
      matriz[3, 3] <- "9"
      desenhar()
      Repita
         Escreva("Deseja colocar um [",cVez,"] em que posição? > ")
         Leia(Jogada)
         Se (Jogada >= 1) e (Jogada <= 9) entao
            pJogada(Jogada)
            finalizado <- probVencer()
         senao
            Invalido()
         FimSe
      Ate (finalizado = verdadeiro)
      EscrevaL("###############")
      EscrevaL("Jogo Finalizado")
      EscrevaL("###############")
fimalgoritmo
