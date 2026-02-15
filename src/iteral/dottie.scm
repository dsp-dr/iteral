;; [[file:../../iteral.org::*Dottie Exports][Dottie Exports:1]]
(define-module (iteral dottie)
  #:use-module (iteral core)
  #:export (dottie
		dottie-properties
		main))
;; Dottie Exports:1 ends here

;; [[file:../../iteral.org::*Computation][Computation:1]]
(define dottie
  (iteral cos))
;; Computation:1 ends here

;; [[file:../../iteral.org::*Properties][Properties:1]]
(define (dottie-properties)
  "Display key properties of the Dottie number."
  (let* ((d dottie)
	     (sin-d (sin d))
	     (expected-sin-d (sqrt (- 1 (* d d)))))
    `((value . ,d)
	  (cos-d . ,(cos d))
	  (residual . ,(- (cos d) d))
	  (sin-d . ,sin-d)
	  (sin-d-from-pythag . ,expected-sin-d)
	  (sin-d-agreement . ,(< (abs (- sin-d expected-sin-d)) 1e-15))
	  (d/pi . ,(/ d (* 4 (atan 1))))
	  (degrees . ,(* d (/ 180 (* 4 (atan 1))))))))
;; Properties:1 ends here

;; [[file:../../iteral.org::*Dottie Entry Point][Dottie Entry Point:1]]
(define (main args)
  (let ((props (dottie-properties)))
    (for-each
     (lambda (pair)
	   (format #t "~20a ~a~%" (car pair) (cdr pair)))
     props)))
;; Dottie Entry Point:1 ends here
