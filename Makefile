.PHONY: servera serverb clean upload all

all: servera serverb

servera:
	cp src/app.py.template src/app.py
	sed -i.bak 's/%%SERVERNAME%%/Server A/g' src/app.py && rm src/app.py.bak
	cp src/Containerfile.template Containerfile
	podman build -t demoserver-a:latest -f Containerfile .

serverb:
	cp src/app.py.template src/app.py
	sed -i.bak 's/%%SERVERNAME%%/Server B/g' src/app.py && rm src/app.py.bak
	cp src/Containerfile.template Containerfile
	podman build -t demoserver-b:latest -f Containerfile .

upload:
	podman login quay.io
	podman push demoserver-a:latest quay.io/kurs/demoserver-a:latest
	podman push demoserver-b:latest quay.io/kurs/demoserver-b:latest

clean:
	rm -rf src/.venv
	rm -f src/app.py
	rm -rf src/__pycache__
	rm -f Containerfile

