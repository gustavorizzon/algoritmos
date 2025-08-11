algoritmo "Corrigindo Provas"
// Autor : Kr4wd3k
// Data : 24/05/2016
var
   gab: vetor[1..5] de Caractere
   Aluno: vetor[1..3] de Caractere
   nAluno: vetor [1..3] de Inteiro
   c, r: Inteiro
   rAl: Caractere
   mTurma: Real

inicio
      EscrevaL("Cadastro de Gabarito")
      EscrevaL("--------------------")
      Para c <- 1 ate 5 faca
           Escreva("Resposta da", r, "a. questão: ")
           Leia(gab[C])
      FimPara
      Para c <- 1 ate 3 faca
           LimpaTela
           EscrevaL(" Aluno:", C)
           EscrevaL("----------")
           Escreva("Nome: ")
           Leia(Aluno[c])
           Para r <- 1 ate 5 faca
                Escreva("Resposta dada na", r, "a. questão: ")
                Leia(rAl)
                Se (rAl = gab[r]) entao
                   nAluno[c] <- nAluno[c] + 2
                FimSe
           FimPara
      FimPara
      LimpaTela
      EscrevaL(" Notas Finais ")
      EscrevaL("-------------------")
      Para c <- 1 ate 3 faca
           EscrevaL(Aluno[c]:10, nAluno[c]:4:1)
      FimPara
      EscrevaL("-------------------")
      mTurma <- (nAluno[1]+nAluno[2]+nAluno[3])/3
      EscrevaL("A média da turma foi:", mTurma)
fimalgoritmo
