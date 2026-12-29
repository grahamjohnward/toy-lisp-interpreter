;;; Original tests from old tests.lisp
(type-of 14)
(type-of 'foo)
(type-of (cons 'a nil))
(type-of "foo")
(type-of #(1 2 3))
(> 3 2 1)
(> 3 1 2)
(> -1 -2 -3)
(< 1 2 3)
(- 10)
(- 10 8)
(- 10 6 3)
(equalp 3 3)
(equalp 3 -1)
(equalp 'foo 'foo)
(equalp 'foo 'bar)
(equalp #(1 2 3) #(1 2 3))
(equalp #(1 2 3) #(1 2 4))
(equalp #(1 2 3) #(1 2 3 4))
(funcall (function (lambda (x) (prog (y) (setq y 12) bof (setq x 36) boo (return (cons x y))))) 14)
(funcall (lambda (x) (+ x 1)) 14)
;; Need to fix bad argcount handling in the VM
;; (defun test-function (a b)
;;   (cons 'hello (+ a b)))
;; (condition-case e (test-function 1) (bad-args1 'not-ok) (bad-args2 'ok))
;; (condition-case e (test-function 1 2 3) (bad-args1 'ok))
(let (x y) (let ((z (prog1 (+ 3 3) (setq x 14) (setq y 12)))) (list x y z)))

;;; Tests moved from tests.c
(svref #(0 1 2) 2)
(condition-case e (svref #(0 1 2) 3) (vector-bounds :ok))
(null nil)
(null t)
(null 'test)
(assoc 'B '((A . (M N)) (B . (car X)) (C . (quote M)) (C . (cdr x))))
(assoc 'X '((A . (M N)) (B . (car X)) (C . (quote M)) (C . (cdr x))))
(car '(a . b))
(cdr '(a . b))
t
3
(cons 'a 'b)
(if (eq (car (cons (quote a) nil)) (quote a)) (quote ok))
(if (eq (car (cons (quote a) nil)) (quote b)) (quote bad) (quote ok))
(funcall (function (lambda (x) (car x))) (cons (quote a) (quote b)))

(progn
  (setq *load-print* nil)
  (load "test-load.lisp"))

(test1 'there)
(let ((x 12)) (set 'x 14) x)
(funcall (function (lambda (x) (set 'x 14) x)) 12)

(let ((x 12)) (set 'x 14) x)
(funcall (function (lambda (x) (set 'x 14) x)) 12)

(let (x) (set 'x (cons 12 13)) (rplaca x 4) (car x))
(let (x) (set 'x (cons 3 5)) (rplacd x 7) (cdr x))

(set-symbol-function 'foo #'(lambda (a b &rest c) (cons c (cons b a))))
(foo 1 2 3)

(two-arg-plus 3 4)
(two-arg-plus 1 1.25)
(two-arg-plus 1.25 1)
(two-arg-plus 1.25 1.25)
