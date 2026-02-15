;; [[file:../../iteral.org::*Convergence Exports][Convergence Exports:1]]
(define-module (iteral convergence)
  #:use-module (iteral core)
  #:export (convergence-order
		compare-functions))
;; Convergence Exports:1 ends here

;; [[file:../../iteral.org::*Order of Convergence][Order of Convergence:1]]
(define* (convergence-order f x0 #:key (steps 100))
  "Estimate the order of convergence by examining error ratios.
Returns approximate order p where |e_{n+1}| ~ |e_n|^p."
  (let* ((x* (iteral f x0))
	     (trace (convergence-trace f x0 #:steps steps))
	     (errors (map (lambda (x) (abs (- x x*))) trace))
	     ;; Filter out zero errors to avoid log(0)
	     (nonzero (filter (lambda (e) (> e 1e-16)) errors)))
    (if (< (length nonzero) 3)
	    'converged-too-fast
	    (let* ((log-errors (map log nonzero))
		   (n (length log-errors))
		   (e1 (list-ref log-errors (- n 3)))
		   (e2 (list-ref log-errors (- n 2)))
		   (e3 (list-ref log-errors (- n 1))))
	      (if (zero? (- e2 e1))
		  +inf.0
		  (/ (- e3 e2) (- e2 e1)))))))
;; Order of Convergence:1 ends here

;; [[file:../../iteral.org::*Function Comparison][Function Comparison:1]]
(define (compare-functions funcs x0)
  "Compare fixed-point iteration across multiple functions.
FUNCS is an alist of (name . function) pairs."
  (map (lambda (pair)
	     (let ((name (car pair))
		   (f (cdr pair)))
	       (call-with-values
		 (lambda () (iterate-to-fixpoint f x0))
		 (lambda (fp iters)
		   `((name . ,name)
		     (fixed-point . ,fp)
		     (iterations . ,iters)
		     (contraction . ,(contraction-factor f x0)))))))
	   funcs))
;; Function Comparison:1 ends here
