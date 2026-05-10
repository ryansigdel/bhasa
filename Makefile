# I help you build and try Bhasa without remembering paths.
.PHONY: compile demo install clean

compile:
	javac com/fisk/bhasa/*.java

demo: compile
	./bin/bhasa example.bhasa

install:
	./install.sh

clean:
	rm -f com/fisk/bhasa/*.class
