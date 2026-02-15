MODULES = src/iteral/core.scm \
          src/iteral/dottie.scm \
          src/iteral/cobweb.scm \
          src/iteral/convergence.scm \
          src/iteral/newton.scm \
          src/iteral/gallery.scm

.PHONY: tangle detangle run newton gallery repl clean

tangle:
	emacs --batch -l org --eval '(org-babel-tangle-file "iteral.org")'

detangle:
	@for f in $(MODULES); do \
		echo "detangle: $$f"; \
		emacs --batch -l org \
		  --eval "(progn (org-babel-detangle \"$$f\") (save-some-buffers t))" 2>&1; \
	done

run: tangle
	guile3 -L src -e '(@ (iteral dottie) main)' --

newton: tangle
	guile3 -L src -e '(@ (iteral newton) main)' --

gallery: tangle
	guile3 -L src -e '(@ (iteral gallery) main)' --

repl: tangle
	guile3 -L src

clean:
	rm -rf src/
