all:
	bison -d minilang.y
	flex minilang.l
	gcc lex.yy.c minilang.tab.c symbol_table.c -lfl -o minilang_compiler
clean:
	rm -f lex.yy.c minilang.tab.c minilang.tab.h minilang_compiler
