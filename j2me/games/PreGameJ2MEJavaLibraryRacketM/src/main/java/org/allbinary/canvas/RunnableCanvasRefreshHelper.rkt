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
;; package org.allbinary.canvas

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./Processor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./Processor.rkt"))

(define RunnableCanvasRefreshHelper%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.canvas.RunnableCanvasRefreshHelper")
    (field [f_runnableCanvas JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_runnableCanvas this) jm_repaint_0))))))
(define (RunnableCanvasRefreshHelper.jclassValue) RunnableCanvasRefreshHelper%)
(JR.registerType "RunnableCanvasRefreshHelper" RunnableCanvasRefreshHelper%)

(JR.registerClass! RunnableCanvasRefreshHelper% Processor% #f)

(define (RunnableCanvasRefreshHelper.jinit_1 this _runnableCanvas)
  (Processor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_runnableCanvas this _runnableCanvas))))
(define (RunnableCanvasRefreshHelper.jnew_1 _runnableCanvas)
  (JR.clinitChain Processor%)
  (define this (new RunnableCanvasRefreshHelper% [jclass "RunnableCanvasRefreshHelper"]))
  (RunnableCanvasRefreshHelper.jinit_1 this _runnableCanvas)
  this)



