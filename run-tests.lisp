(let ((s1 (open "tests.lisp" :read))
      (s2 (open "test-results.lisp" :read)))
  (condition-case eof
      (let (input expected)
	(tagbody
	 loop
	   (setq input (read1 s1))
           (setq expected (read1 s2))
           (princ
            (if (equalp (eval input) expected) "." "*"))
           (go loop)))
    (end-of-file t)))
