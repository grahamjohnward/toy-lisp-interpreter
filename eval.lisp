;; Implementation of eval for the stack machine
(defun %eval-compiled-code (compiled-code)
  (funcall
   (%vm-make-function #(0 nil nil)
                      (assemble `(pop ,@compiled-code ret)))))

(defun eval (expr)
  (%eval-compiled-code (%compile-toplevel expr nil)))
