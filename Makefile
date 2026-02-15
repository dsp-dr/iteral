.PHONY: tangle run newton gallery repl clean

tangle:
	emacs --batch -l org --eval '(org-babel-tangle-file "iteral.org")'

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
