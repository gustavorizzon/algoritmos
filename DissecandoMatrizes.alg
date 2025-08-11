algoritmo "Dissecando Matrizes"
// Autor : Kr4wd3k
// Data : 24/05/2016
var
   matriz: vetor[1..4, 1..4] de Inteiro
   l, c, op: Inteiro
   
Procedimento desenharMenu()
inicio
      EscrevaL("Menú de Opções")
      EscrevaL("---------------------")
      EscrevaL("[1] Mostrar a Matriz")
      EscrevaL("[2] Diagonal Principal")
      EscrevaL("[3] Triangulo Superior")
      EscrevaL("[4] Triangulo Inferior")
      EscrevaL("[5] Sair")
      Escreva("--------- Opção: ")
FimProcedimento

inicio
   Para l <- 1 ate 4 faca
       Para c <- 1 ate 4 faca
            Escreva("Digite um número para a posição [", l, ",", c, "] da matriz: ")
            Leia(matriz[l, c])
       FimPara
   FimPara
   LimpaTela
   desenharMenu()
   Repita
         Leia(op)
         LimpaTela
         Escolha (op)
                Caso 1
                     Para l <- 1 ate 4 faca
                          Para c <- 1 ate 4 faca
                               Escreva(matriz[l, c]:4)
                          FimPara
                          EscrevaL()
                     FimPara
                     EscrevaL("---------------------")
                Caso 2
                     Para l <- 1 ate 4 faca
                          Para c <- 1 ate 4 faca
                               Se (l = c) entao
                                    Escreva(matriz[l, c]:4)
                               senao
                                    Escreva(" ":4)
                               FimSe
                          FimPara
                          EscrevaL()
                     FimPara
                     EscrevaL("---------------------")
                Caso 3
                     Para l <- 1 ate 4 faca
                          Para c <- 1 ate 4 faca
                               Se (c > l) entao
                                    Escreva(matriz[l, c]:4)
                               senao
                                    Escreva(" ":4)
                               FimSe
                          FimPara
                          EscrevaL()
                     FimPara
                     EscrevaL("---------------------")
                Caso 4
                     Para l <- 1 ate 4 faca
                          Para c <- 1 ate 4 faca
                               Se (c < l) entao
                                    Escreva(matriz[l, c]:4)
                               senao
                                    Escreva(" ":4)
                               FimSe
                          FimPara
                          EscrevaL()
                     FimPara
                     EscrevaL("---------------------")
         FimEscolha
         desenharMenu()
   Ate (op = 5)
fimalgoritmo
