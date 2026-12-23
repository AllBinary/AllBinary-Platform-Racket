#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.canvas.transition.progress

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/thread/ARunnable.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/thread/ARunnable.rkt"))

(define ProgressRunnable%
  (class ARunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.ProgressRunnable")
    (field [f_midletActivity JR.null])
    (field [f_progressCanvas JR.null])
    (define/override (jm_run_0)
    (let ()
      (let/ec jreturn (void))))))
(define (ProgressRunnable.jclassValue) ProgressRunnable%)
(JR.registerType "ProgressRunnable" ProgressRunnable%)

(JR.registerClass! ProgressRunnable% ARunnable% #f)

(define (ProgressRunnable.jinit_2 this _midletActivity _progressCanvas)
  (ARunnable.jinit_0 this)
    
    
    (let ([_midletActivity2 JR.null])
      (let/ec jreturn
        (set! _midletActivity2 _midletActivity)
        (JR.set-field! f_midletActivity this _midletActivity2)
        (JR.set-field! f_progressCanvas this _progressCanvas))))
(define (ProgressRunnable.jnew_2 _midletActivity _progressCanvas)
  (JR.clinitChain ARunnable%)
  (define this (new ProgressRunnable% [jclass "ProgressRunnable"]))
  (ProgressRunnable.jinit_2 this _midletActivity _progressCanvas)
  this)



