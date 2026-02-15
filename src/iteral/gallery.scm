;; [[file:../../iteral.org::*Gallery Exports][Gallery Exports:1]]
(define-module (iteral gallery)
  #:use-module (iteral core)
  #:export (golden-ratio-iteration
		golden-ratio
		omega-iteration
		omega-constant
		babylonian-step
		babylonian-sqrt
		plastic-iteration
		plastic-ratio
		gallery-report
		main))
;; Gallery Exports:1 ends here

;; [[file:../../iteral.org::*Golden Ratio (φ ≈ 1.618)][Golden Ratio (φ ≈ 1.618):1]]
(define (golden-ratio-iteration x)
  "x = 1 + 1/x  →  φ = (1+√5)/2"
  (+ 1 (/ 1 x)))

(define golden-ratio
  (iteral golden-ratio-iteration 1.0))
;; Golden Ratio (φ ≈ 1.618):1 ends here

;; [[file:../../iteral.org::*Omega Constant (Ω ≈ 0.567)][Omega Constant (Ω ≈ 0.567):1]]
(define (omega-iteration x)
  "x = e^{-x}  →  Ω = W(1)"
  (exp (- x)))

(define omega-constant
  (iteral omega-iteration 0.5))
;; Omega Constant (Ω ≈ 0.567):1 ends here

;; [[file:../../iteral.org::*Babylonian Square Root (1800 BC)][Babylonian Square Root (1800 BC):1]]
(define (babylonian-step a)
  "Return the Babylonian iteration for √a."
  (lambda (x) (/ (+ x (/ a x)) 2)))

(define (babylonian-sqrt a)
  "Compute √a by Babylonian iteration.
Starting guess is (a+1)/2, the arithmetic mean of 1 and a."
  (iteral (babylonian-step a) (/ (+ a 1.0) 2)))
;; Babylonian Square Root (1800 BC):1 ends here

;; [[file:../../iteral.org::*Plastic Ratio (ρ ≈ 1.325)][Plastic Ratio (ρ ≈ 1.325):1]]
(define (plastic-iteration x)
  "x = (1 + x)^{1/3}  →  ρ, the plastic ratio"
  (expt (+ 1 x) (/ 1.0 3)))

(define plastic-ratio
  (iteral plastic-iteration 1.0))
;; Plastic Ratio (ρ ≈ 1.325):1 ends here

;; [[file:../../iteral.org::*Gallery Report][Gallery Report:1]]
(define (gallery-report)
  "Compute properties of all gallery fixed points."
  (let ((phi (/ (+ 1.0 (sqrt 5.0)) 2.0)))
    `((golden-ratio
	   (equation . "x = 1 + 1/x")
	   (value . ,golden-ratio)
	   (exact . ,phi)
	   (error . ,(abs (- golden-ratio phi)))
	   (iterations . ,(call-with-values
			    (lambda () (iterate-to-fixpoint golden-ratio-iteration 1.0))
			    (lambda (_ n) n)))
	   (contraction . ,(contraction-factor golden-ratio-iteration 1.0)))
	  (omega-constant
	   (equation . "x = e^{-x}")
	   (value . ,omega-constant)
	   (Omega*e^Omega . ,(* omega-constant (exp omega-constant)))
	   (iterations . ,(call-with-values
			    (lambda () (iterate-to-fixpoint omega-iteration 0.5))
			    (lambda (_ n) n)))
	   (contraction . ,(contraction-factor omega-iteration 0.5)))
	  (sqrt-2
	   (equation . "x = (x + 2/x) / 2")
	   (value . ,(babylonian-sqrt 2))
	   (exact . ,(sqrt 2))
	   (error . ,(abs (- (babylonian-sqrt 2) (sqrt 2))))
	   (iterations . ,(call-with-values
			    (lambda () (iterate-to-fixpoint (babylonian-step 2) 1.5))
			    (lambda (_ n) n)))
	   (convergence . quadratic))
	  (plastic-ratio
	   (equation . "x = (1+x)^{1/3}")
	   (value . ,plastic-ratio)
	   (x^3-x-1 . ,(- (expt plastic-ratio 3) plastic-ratio 1))
	   (iterations . ,(call-with-values
			    (lambda () (iterate-to-fixpoint plastic-iteration 1.0))
			    (lambda (_ n) n)))
	   (contraction . ,(contraction-factor plastic-iteration 1.0))))))
;; Gallery Report:1 ends here

;; [[file:../../iteral.org::*Gallery Entry Point][Gallery Entry Point:1]]
(define (main args)
  (for-each
   (lambda (entry)
     (let ((name (car entry))
	       (props (cdr entry)))
	   (format #t "~%--- ~a ---~%" name)
	   (for-each
	    (lambda (prop)
	      (format #t "  ~20a ~a~%" (car prop) (cdr prop)))
	    props)))
   (gallery-report)))
;; Gallery Entry Point:1 ends here
