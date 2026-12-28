(defparameter *load-print* t)

(defun load (source-file)
  (let ((in-stream (open source-file :read)))
    (condition-case eof
	(let (input)
	  (tagbody
	   loop
	     (setq input (read1 in-stream))
             (let ((result (eval input)))
               (when *load-print*
                 (print result)))
             (go loop)))
      (end-of-file t))))
