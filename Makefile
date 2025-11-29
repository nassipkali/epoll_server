build: myserver.c
	cc myserver.c -o myserver
	cp myserver myserver_1.0-1/usr/bin/
	dpkg-deb --build myserver_1.0-1

clean:
	rm -f myserver
	rm -f myserver_1.0-1/usr/bin/myserver
	rm -f myserver_1.0-1.deb

install: build
	sudo dpkg -i myserver_1.0-1.deb