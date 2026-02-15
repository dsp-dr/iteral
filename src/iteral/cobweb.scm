;; [[file:../../iteral.org::*Cobweb Exports][Cobweb Exports:1]]
(define-module (iteral cobweb)
  #:use-module (iteral core)
  #:export (cobweb-points))
;; Cobweb Exports:1 ends here

;; [[file:../../iteral.org::*Cobweb Generation][Cobweb Generation:1]]
(define* (cobweb-points f x0 #:key (steps 30))
  "Generate cobweb plot coordinate pairs for f starting at x0.
Returns a list of (x . y) pairs tracing the cobweb path."
  (let loop ((x x0)
	       (n 0)
	       (acc (list (cons x0 0))))
    (if (>= n steps)
	  (reverse acc)
	  (let ((fx (f x)))
	    (loop fx
		  (+ n 1)
		  (cons (cons fx fx)          ;; horizontal to y=x
			(cons (cons x fx)     ;; vertical to y=f(x)
			      acc)))))))
;; Cobweb Generation:1 ends here
