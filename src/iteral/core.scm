;; [[file:../../iteral.org::*Core Exports][Core Exports:1]]
(define-module (iteral core)
  #:use-module (srfi srfi-1)
  #:export (iterate-to-fixpoint
		iteral
		contraction-factor
		convergence-trace))
;; Core Exports:1 ends here

;; [[file:../../iteral.org::*Fixed-Point Iteration][Fixed-Point Iteration:1]]
(define* (iterate-to-fixpoint f x0
				  #:key
				  (epsilon 1e-15)
				  (max-iter 1000))
  "Iterate f from x0 until convergence within epsilon.
Returns (values fixed-point iterations)."
  (let loop ((x x0)
		 (n 0))
    (let ((x-next (f x)))
	  (if (or (< (abs (- x-next x)) epsilon)
		  (>= n max-iter))
	      (values x-next n)
	      (loop x-next (+ n 1))))))
;; Fixed-Point Iteration:1 ends here

;; [[file:../../iteral.org::*Iteral (Salov's notation)][Iteral (Salov's notation):1]]
(define* (iteral f #:optional (x0 0.0) #:key (epsilon 1e-15))
  "Compute the iteral of f: the fixed point reached from x0."
  (call-with-values
    (lambda () (iterate-to-fixpoint f x0 #:epsilon epsilon))
    (lambda (fp _) fp)))
;; Iteral (Salov's notation):1 ends here

;; [[file:../../iteral.org::*Contraction Analysis][Contraction Analysis:1]]
(define* (contraction-factor f x0 #:key (steps 50))
  "Estimate the contraction factor of f near its fixed point.
Returns the ratio |e_{n+1}|/|e_n| for the last step.
For linear convergence this approaches |f'(x*)|."
  (let* ((x* (iteral f x0))
	     (trace (convergence-trace f x0 #:steps steps))
	     (errors (map (lambda (x) (abs (- x x*))) trace))
	     (n (length errors)))
    (if (< n 2)
	    0.0
	    (let ((e-prev (list-ref errors (- n 2)))
		  (e-last (list-ref errors (- n 1))))
	      (if (zero? e-prev)
		  0.0
		  (/ e-last e-prev))))))
;; Contraction Analysis:1 ends here

;; [[file:../../iteral.org::*Convergence Trace][Convergence Trace:1]]
(define* (convergence-trace f x0 #:key (steps 100))
  "Return the first N iterates of f starting from x0."
  (let loop ((x x0)
		 (n 0)
		 (acc (list x0)))
    (if (>= n steps)
	    (reverse acc)
	    (let ((x-next (f x)))
	      (loop x-next (+ n 1) (cons x-next acc))))))
;; Convergence Trace:1 ends here
