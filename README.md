
# Server A-B

Bygger två containerimages som kör en enkel Python Flask-applikation som säger "Server A", eller "Server B" när du anropar den på `/` eller `/api/server` . Dessa containerimages använder jag för att demonstrera hur vi kan byta ut en container under drift, till exempel i OpenShift kluster. Det enda syftet med dem är att den studerande skall se att det står Server B nu, istället för Server A.

I katalogen `src/` finns:

- `app.py.template` som blir `app.py` när make har ersatt `%%SERVERNAME%%` i den.
- `Containerfile.template` som blir `Containerfile` och används för att bygga containerimagen.

Allt byggs med `Makefile`:

- `all` bygger både servera och serverb containerimages.
- `servera` bygger bara servera
- `serverb` bygger bara serverb
- `upload` pushar upp images till quay.io, se till att vara inloggad först! (`podman login`)
- `clean` städar upp lite när du är klar.


## Att använda image

För att ladda ner de imgaes jag skapat (de är publika och går att ladda ner):

- `podman pull quay.io/kurs/demoserver-a:latest`
- `podman pull quay.io/kurs/demoserver-b:latest`

## Bidra

> Om du hittar möjligheter att förbättra eller utöka detta, tveka inte på att forka projektet och gör en pull request. Vill du bjuda mig på en kaffe som tack för att jag sparade tid åt dig? Kolla på [jonasbjork.link](https://jonasbjork.link) hur du kan skicka pengar.

## Licens

```
MIT License

Copyright (c) 2025 Jonas Björk

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```