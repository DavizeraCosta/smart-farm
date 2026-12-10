# /function smart_farm:demo_on  ->  acelera o crescimento das plantas para demonstrações (apenas no mundo de testes).
gamerule randomTickSpeed 300
tellraw @s [{"text":"[Smart Farm] ","color":"green","bold":true},{"text":"Modo demonstração: crescimento acelerado (randomTickSpeed 300).","color":"yellow","bold":false}]
