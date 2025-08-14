create database Brasileirao_2024
use Brasileirao_2024
--- Primeiro exercicio
Select distinct Time
from Classificacao
--- Classificação da ultima rodada 
Select * 
From Classificacao
Order by Rodada Desc 

--- Classificacão na 10 rodada
SELECT *
FROM Classificacao
Where Rodada = 10 and Posicao Between 1 and 4 

Select Time
From Classificacao
Where Rodada = 29 and Vitorias Between 5 and 8

--- Partidas com muitos gols
Select Placar_Mandante,Placar_Visitante,Mandante 
From Partidas_Realizadas
Where (Placar_Mandante + Placar_Visitante) >= 4 

--- Partidas de times realizados 
Select *
From Partidas_Realizadas
Where Mandante = 'Corinthians' or Visitante = 'Corinthians'

select *
From Partidas_Realizadas
Where Estadio = 'Maracanã'

Select *
From Partidas_Nao_Realizadas
Where Rodada = 5

----Nivel intermediario de soluções

-- Total de Gols por Time
Select Time, Sum(Gols_Feitos), Sum(Gols_Sofridos)
From(
Select Mandante As Time, Placar_Mandante as Gols_Feitos, Placar_Visitante as Gols_Sofridos
From Partidas_Realizadas
Union All
Select Visitante as Time, Placar_Visitante as Gols_Feitos, Placar_Mandante as Gols_Sofrido
From Partidas_Realizadas
) AS Tabela_Unificada
Group By Time
Order By Time

--- Time com mais Vitórias em casa
Select Mandante as Time, COUNT(*) as Vitorias_Casa
From Partidas_Realizadas
Where Placar_Mandante > Placar_Visitante
Group By Mandante
Order By Vitorias_Casa Desc

--- Classificacao por time 
Select
C.Posicao,
C.Time,
C.Pontos,
PR.Visitante,
PR.Placar_Mandante,
PR.Placar_Visitante,
PR.Estadio
From Classificacao as C
Inner Join Partidas_Realizadas as PR ON C.Time = PR.Mandante and C.Rodada = PR.Rodada
Where C.Rodada = 5

--- Time que mais Empatou Fora de casa 
Select Visitante as Time, Count(*) Empate_Fora
From Partidas_Realizadas
Where Placar_Visitante = Placar_Mandante
Group By Visitante
Order By Empate_Fora Desc

--- times com saldo de gols negativos
Select Time, Posicao, Pontos, SG as Saldo_de_Gols
From Classificacao
Where SG < 0 and Rodada = (Select Max(Rodada) from Classificacao)
order by Saldo_de_Gols asc 