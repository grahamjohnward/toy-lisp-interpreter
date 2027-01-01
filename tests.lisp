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
(two-arg-minus 7 4)
(two-arg-minus 2 0.25)
(two-arg-minus 1.25 1)
(two-arg-minus 1.25 0.5)
(two-arg-times 3 4)
(two-arg-times -3 4)
(two-arg-times 65536 65536)
(two-arg-times 2 1.25)
(two-arg-times 1.25 2)
(two-arg-times 2.5 2.5)
(two-arg-divide 256 -2)
(two-arg-divide 10 2.5)
(two-arg-divide 2.5 2)
(two-arg-divide 7.5 2.5)
(= 3 3)
(= 4 3)

;; test_integer_bug
(two-arg-minus (two-arg-minus 123 12) 312312)

(condition-case e (raise 'ohno 14) (ohno (cons 'error-was e)) (didnt-happen 'frob))

(functionp (function (lambda (x) (cons x x))))
(functionp (function cons))
;; This is nil since #'foo evaluates to the symbol foo - need to fix:
(functionp 'foo)
(functionp 14)

(princ-to-string '(a b))
(princ-to-string "bof")

(princ-to-string (function (lambda (x) (cons x x))))
;; See above - this prints the symbol cons, not #<function cons>:
(princ-to-string (function cons))

(condition-case e (cons x x) (unbound-variable (cons 'ohdear e)))
(progn (putprop 'foo 'greeting '(hello world)) (get 'foo 'greeting))

(defmacro if2 (test then else) `(if ,test ,then ,else))
(if2 (eq (car (cons 3 4)) 3) (two-arg-plus 9 9) 'bof)
(if2 (eq (car (cons 3 4)) 4) (two-arg-plus 9 9) 'bof)
(defmacro when2 (test &body then) `(if ,test (progn ,@then) nil))
(let ((x 'foo)) (when (eq (car (cons 3 2)) 3) (set 'x 'bof) (cons x 14)))

;; Test optional arguments - these only work by accident!
(set-symbol-function 'test #'(lambda (a &optional b) (cons 'hello (cons a (cons b 'foo)))))
(test 3 4)
(test 3)

(let ((x 3) (y 4)) (progn (set 'x 12) (set 'y 13) (cons x y)))
(let ((x 10)) (block b (tagbody iterate (if (= x 0) (return-from b 'done) (progn (set 'x (two-arg-minus x 1)) (go iterate))))))
(let ((x 2)) (progn (tagbody (set 'x 14)) x))
(tagbody 14)
(block b
  (tagbody
     (condition-case e
         (raise 'ohno)
       (ohno (go hello)))
     (return-from b 'bad)
   hello
     (return-from b 'hello)))
(let ((x 14)) (tagbody foo (set 'x (two-arg-plus x 1)) (go frob) (set 'x (two-arg-plus x 1)) frob) x)
(let ((a 3) (b (two-arg-plus 10 2)) (c 'frob) (d 14) x) (set 'd 8) (cons (two-arg-plus a b) (cons c (cons x d))))
(defmacro ooh (x) `(aah ,x))
(defmacro aah (x) `(bar ,x))
(macroexpand-1 '(ooh (frob)))
(macroexpand '(ooh (frob)))

;; This is based on test_macro_inside_quasiquote, however
;; quasiquotation works differently here and I'm not sure the test
;; carries over
(defmacro prog1- (&body forms)
  (let ((first (car forms))
        (result (gensym)))
    `(progn
       (let ((,result ,first))
         ,@(cdr forms)
         ,result))))
(macroexpand-all '`(foobar ,(prog1- (a) (b) (c))))

(macroexpand-all '(if nil 'ooh (ooh (frob))))
(macroexpand-all '(progn (ooh (frob)) (aah (hello))))
(macroexpand-all '(lambda (x) (ooh (frob)) (aah (hello))))
(macroexpand-all '(tagbody (ooh (frob)) foo (aah (hello)) (go foo)))
(macroexpand-all '(prog (a b) (ooh (frob)) foo (aah (hello)) (go foo)))

(defmacro frob (x) 'x)
(macroexpand-all '(set (frob 3) (aah (hello))))

(macroexpand-all '(let ((a 14) (b (ooh y))) (ooh b)))
(macroexpand-all '(defmacro mymacro (a b) (ooh a) (aah b)))
(macroexpand-all '(condition-case e (ooh 3) (ohno (aah 9)) (didnt-happen e)))

;; lambda implicit progn
(funcall (function (lambda (a b) (set 'a 12) (set 'b 14) (cons a b))) 3 4)

(let ((x (make-vector 4))) (set-svref x 3 'frob) (set-svref x 2 14) (cons x (cons (svref x 3) (cons (svref x 2) nil))))

(condition-case e (eval '(2 2)) (bad-expression e))
(condition-case e (eval ',foo) (runtime-error e))

(string-equal-p "foo" "foo")
(string-equal-p "foo" "bar")

(length '(a b c))
(length #(1 2 3 4 5))
(length #( ))
(length nil)

;; Empty vector tests
(type-of #())
(length #())
#()
