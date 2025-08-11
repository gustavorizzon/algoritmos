algoritmo "Analisador"
// Autor : Kr4wd3k
// Data : 24/05/2016
var
   Sval, Dcin, Vnul, Svalp, C, N: Inteiro
   Mval : Real

inicio
      Sval <- 0
      Dcin <- 0
      Vnul <- 0
      Svalp <- 0
      Para C <- 1 ate 5 faca
           Escreva("Digite o ", C, "o número: ")
           Leia(N)
           Sval <- Sval + N
           Se (N % 5 = 0) entao
              Dcin <- Dcin + 1
           FimSe
           Se (N = 0) entao
              Vnul <- Vnul + 1
           FimSe
           Se (N % 2 = 0) entao
              Svalp <- Svalp + N
           FimSe
      FimPara
      Mval <- Sval / (C - 1)
      EscrevaL("A soma entre os valores é: ", Sval)
      EscrevaL("A média entre os valores é: ", Mval)
      EscrevaL("Os valores divisiveis por cinco são: ", Dcin)
      EscrevaL("Os valores nulos são: ", Vnul)
      EscrevaL("A soma dos valores pares é: ", Svalp)
fimalgoritmo
