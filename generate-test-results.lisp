;; Hack so gensym counters match between this script and run-tests.lisp
(progn
  (gensym)
  (gensym)
  (gensym)
  (gensym)
  t)
(let ((in-stream (open "tests.lisp" :read))
      (out-stream (open "test-results.lisp" :write)))
  (condition-case eof
      (let (input)
	(tagbody
	 loop
	   (setq input (read1 in-stream))
           (princ "; " out-stream)
           (print input out-stream)
           (print (eval input) out-stream)
           (go loop)))
    (end-of-file t)))
