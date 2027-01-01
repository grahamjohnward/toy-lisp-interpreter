; (type-of 14)
integer
; (type-of 'foo)
symbol
; (type-of (cons 'a nil))
cons
; (type-of "foo")
string
; (type-of #(1 2 3))
vector
; (> 3 2 1)
t
; (> 3 1 2)
nil
; (> -1 -2 -3)
t
; (< 1 2 3)
t
; (- 10)
-10
; (- 10 8)
2
; (- 10 6 3)
1
; (equalp 3 3)
t
; (equalp 3 -1)
nil
; (equalp 'foo 'foo)
t
; (equalp 'foo 'bar)
nil
; (equalp #(1 2 3) #(1 2 3))
t
; (equalp #(1 2 3) #(1 2 4))
nil
; (equalp #(1 2 3) #(1 2 3 4))
nil
; (funcall (function (lambda (x) (prog (y) (setq y 12) bof (setq x 36) boo (return (cons x y))))) 14)
(36 . 12)
; (funcall (lambda (x) (+ x 1)) 14)
15
; (let (x y) (let ((z (prog1 (+ 3 3) (setq x 14) (setq y 12)))) (list x y z)))
(14 12 6)
; (svref #(0 1 2) 2)
2
; (condition-case e (svref #(0 1 2) 3) (vector-bounds :ok))
:ok
; (null nil)
t
; (null t)
nil
; (null 'test)
nil
; (assoc 'B '((A M N) (B car X) (C quote M) (C cdr x)))
(B car X)
; (assoc 'X '((A M N) (B car X) (C quote M) (C cdr x)))
nil
; (car '(a . b))
a
; (cdr '(a . b))
b
; t
t
; 3
3
; (cons 'a 'b)
(a . b)
; (if (eq (car (cons 'a nil)) 'a) 'ok)
ok
; (if (eq (car (cons 'a nil)) 'b) 'bad 'ok)
ok
; (funcall (function (lambda (x) (car x))) (cons 'a 'b))
a
; (progn (setq *load-print* nil) (load "test-load.lisp"))
t
; (test1 'there)
(hello . there)
; (let ((x 12)) (set 'x 14) x)
14
; (funcall (function (lambda (x) (set 'x 14) x)) 12)
14
; (let ((x 12)) (set 'x 14) x)
14
; (funcall (function (lambda (x) (set 'x 14) x)) 12)
14
; (let (x) (set 'x (cons 12 13)) (rplaca x 4) (car x))
4
; (let (x) (set 'x (cons 3 5)) (rplacd x 7) (cdr x))
7
; (set-symbol-function 'foo (function (lambda (a b &rest c) (cons c (cons b a)))))
foo
; (foo 1 2 3)
((3) 2 . 1)
; (two-arg-plus 3 4)
7
; (two-arg-plus 1 1.25)
2.25
; (two-arg-plus 1.25 1)
2.25
; (two-arg-plus 1.25 1.25)
2.5
; (two-arg-minus 7 4)
3
; (two-arg-minus 2 0.25)
1.75
; (two-arg-minus 1.25 1)
0.25
; (two-arg-minus 1.25 0.5)
0.75
; (two-arg-times 3 4)
12
; (two-arg-times -3 4)
-12
; (two-arg-times 65536 65536)
4294967296
; (two-arg-times 2 1.25)
2.5
; (two-arg-times 1.25 2)
2.5
; (two-arg-times 2.5 2.5)
6.25
; (two-arg-divide 256 -2)
-128
; (two-arg-divide 10 2.5)
4.
; (two-arg-divide 2.5 2)
1.25
; (two-arg-divide 7.5 2.5)
3.
; (= 3 3)
t
; (= 4 3)
nil
; (two-arg-minus (two-arg-minus 123 12) 312312)
-312201
; (condition-case e (raise 'ohno 14) (ohno (cons 'error-was e)) (didnt-happen 'frob))
(error-was ohno . 14)
; (functionp (function (lambda (x) (cons x x))))
t
; (functionp (function cons))
nil
; (functionp 'foo)
nil
; (functionp 14)
nil
; (princ-to-string '(a b))
"(a b)"
; (princ-to-string "bof")
"bof"
; (princ-to-string (function (lambda (x) (cons x x))))
"#<function>"
; (princ-to-string (function cons))
"cons"
; (condition-case e (cons x x) (unbound-variable (cons 'ohdear e)))
(ohdear unbound-variable . x)
; (progn (putprop 'foo 'greeting '(hello world)) (get 'foo 'greeting))
(hello world)
; (defmacro if2 (test then else) `(if ,test ,then ,else))
if2
; (if2 (eq (car (cons 3 4)) 3) (two-arg-plus 9 9) 'bof)
18
; (if2 (eq (car (cons 3 4)) 4) (two-arg-plus 9 9) 'bof)
bof
; (defmacro when2 (test &body then) `(if ,test (progn ,@then) nil))
when2
; (let ((x 'foo)) (when (eq (car (cons 3 2)) 3) (set 'x 'bof) (cons x 14)))
(bof . 14)
; (set-symbol-function 'test (function (lambda (a &optional b) (cons 'hello (cons a (cons b 'foo))))))
test
; (test 3 4)
(hello 3 4 . foo)
; (test 3)
(hello 3 nil . foo)
; (let ((x 3) (y 4)) (progn (set 'x 12) (set 'y 13) (cons x y)))
(12 . 13)
; (let ((x 10)) (block b (tagbody iterate (if (= x 0) (return-from b 'done) (progn (set 'x (two-arg-minus x 1)) (go iterate))))))
done
; (let ((x 2)) (progn (tagbody (set 'x 14)) x))
14
; (tagbody 14)
nil
; (block b (tagbody (condition-case e (raise 'ohno) (ohno (go hello))) (return-from b 'bad) hello (return-from b 'hello)))
hello
; (let ((x 14)) (tagbody foo (set 'x (two-arg-plus x 1)) (go frob) (set 'x (two-arg-plus x 1)) frob) x)
15
; (let ((a 3) (b (two-arg-plus 10 2)) (c 'frob) (d 14) x) (set 'd 8) (cons (two-arg-plus a b) (cons c (cons x d))))
(15 frob nil . 8)
; (defmacro ooh (x) `(aah ,x))
ooh
; (defmacro aah (x) `(bar ,x))
aah
; (macroexpand-1 '(ooh (frob)))
((aah (frob)) . t)
; (macroexpand '(ooh (frob)))
(bar (frob))
; (defmacro prog1- (&body forms) (let ((first (car forms)) (result (gensym))) `(progn (let ((,result ,first)) ,@(cdr forms) ,result))))
prog1-
; (macroexpand-all '`(foobar ,(prog1- (a) (b) (c))))
`(foobar ,(progn (let ((g47 (a))) (b) (c) g47)))
; (macroexpand-all '(if nil 'ooh (ooh (frob))))
(if nil 'ooh (bar (frob)))
; (macroexpand-all '(progn (ooh (frob)) (aah (hello))))
(progn (bar (frob)) (bar (hello)))
; (macroexpand-all '(lambda (x) (ooh (frob)) (aah (hello))))
(function (lambda (x) (bar (frob)) (bar (hello))))
; (macroexpand-all '(tagbody (ooh (frob)) foo (aah (hello)) (go foo)))
(tagbody (bar (frob)) foo (bar (hello)) (go foo))
; (macroexpand-all '(prog (a b) (ooh (frob)) foo (aah (hello)) (go foo)))
(block nil (let (a b) (tagbody (bar (frob)) foo (bar (hello)) (go foo))))
; (defmacro frob (x) 'x)
frob
; (macroexpand-all '(set (frob 3) (aah (hello))))
(set x (bar (hello)))
; (macroexpand-all '(let ((a 14) (b (ooh y))) (ooh b)))
(let ((a 14) (b (bar y))) (bar b))
; (macroexpand-all '(defmacro mymacro (a b) (ooh a) (aah b)))
(eval-when :compile-toplevel (progn (let ((result (set-symbol-function 'mymacro (function (lambda (a b) (block mymacro (bar a) (bar b))))))) (putprop 'mymacro 'macro 't) result)))
; (macroexpand-all '(condition-case e (ooh 3) (ohno (aah 9)) (didnt-happen e)))
(condition-case e (bar 3) ((ohno (bar 9)) (didnt-happen e)))
; (funcall (function (lambda (a b) (set 'a 12) (set 'b 14) (cons a b))) 3 4)
(12 . 14)
; (let ((x (make-vector 4))) (set-svref x 3 'frob) (set-svref x 2 14) (cons x (cons (svref x 3) (cons (svref x 2) nil))))
(#(nil nil 14 frob) frob 14)
; (condition-case e (eval '(2 2)) (bad-expression e))
(bad-expression 2 2)
; (condition-case e (eval ',foo) (runtime-error e))
(runtime-error . comma-not-inside-backquote)
; (string-equal-p "foo" "foo")
t
; (string-equal-p "foo" "bar")
nil
; (length '(a b c))
3
; (length #(1 2 3 4 5))
5
; (length #())
0
; (length nil)
0
; (type-of #())
vector
; (length #())
0
; #()
#()
