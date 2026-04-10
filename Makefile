# Variables
FILE = WorksheetExample
VIEWER = okular

# 'all' now depends on 'view'.
# This tells Make: "To do 'all', I must first satisfy 'view'."
all: view

# 'view' depends on 'build'.
# This tells Make: "Don't open the viewer until the build is finished."
view: build
	$(VIEWER) PDFs/$(FILE).pdf --unique &

# The actual compilation
build:
	lualatex --output-directory PDFs $(FILE).tex

clean:
	rm -f PDFs/$(FILE).{aux,log,out,toc,fdb_latexmk,fls}
	rm -f $(FILE).{aux,log,out,toc,fdb_latexmk,fls}

distclean: clean
	rm -f PDFs/$(FILE).pdf
	rm -f $(FILE).pdf
