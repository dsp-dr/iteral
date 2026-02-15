;; [[file:../../iteral.org::*Newton Exports][Newton Exports:1]]
(define-module (iteral newton)
  #:use-module (iteral core)
  #:export (newton-cos-iteration
		newton-dottie
		dottie-comparison
		main))
;; Newton Exports:1 ends here

;; [[file:../../iteral.org::*Newton Step][Newton Step:1]]
(define (newton-cos-iteration x)
  "One Newton step for cos(x) = x."
  (+ x (/ (- (cos x) x)
	       (+ (sin x) 1))))
;; Newton Step:1 ends here

;; [[file:../../iteral.org::*Newton Dottie][Newton Dottie:1]]
(define newton-dottie
  (iteral newton-cos-iteration))
;; Newton Dottie:1 ends here

;; [[file:../../iteral.org::*Head-to-Head Comparison][Head-to-Head Comparison:1]]
(define* (dottie-comparison #:key (x0 0.0))
  "Compare naive cos iteration vs Newton for the Dottie number."
  (let ((naive (call-with-values
		     (lambda () (iterate-to-fixpoint cos x0))
		     list))
	    (newton (call-with-values
		      (lambda () (iterate-to-fixpoint newton-cos-iteration x0))
		      list)))
    `((naive  (fixed-point . ,(car naive))  (iterations . ,(cadr naive)))
	  (newton (fixed-point . ,(car newton)) (iterations . ,(cadr newton))))))
;; Head-to-Head Comparison:1 ends here

;; [[file:../../iteral.org::*Newton Entry Point][Newton Entry Point:1]]
(define (main args)
  (let* ((result (dottie-comparison))
	     (naive-entry (assoc 'naive result))
	     (newton-entry (assoc 'newton result))
	     (n1 (assoc-ref (cdr naive-entry) 'iterations))
	     (n2 (assoc-ref (cdr newton-entry) 'iterations)))
    (format #t "~%=== Dottie Number: cos(x) = x ===~%~%")
    (format #t "  Naive (cos):  ~a iterations (linear, rate ~,3f)~%"
		n1 (contraction-factor cos 0.0))
    (format #t "  Newton:       ~a iterations (quadratic)~%" n2)
    (format #t "  Speedup:      ~ax~%" (round (/ n1 n2)))
    (format #t "  Fixed point:  ~a~%" (assoc-ref (cdr naive-entry) 'fixed-point))
    (format #t "  Residual:     ~a~%~%" (- (cos newton-dottie) newton-dottie))))
;; Newton Entry Point:1 ends here
