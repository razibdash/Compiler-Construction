input = input.txt
output = output.txt

main: cal1.l cal2.y
	bison -d cal2.y 
	flex cal1.l 
	gcc cal2.tab.c lex.yy.c
	./a.exe <input.txt> output.txt

