#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.displayable

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/thread/ARunnable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/thread/ARunnable.rkt"))

(define RepaintRunnable%
  (class ARunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.RepaintRunnable")
    (field [f_canvas JR.null])
    (define/override (jm_run_0)
    (let ([_commonStrings JR.null][_logUtil JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (JR.send (JR.get-field f_canvas this) jm_repaint_0)
            (JR.send (DisplayInfoSingleton.jm_getInstance_0) jm_process_0)))))))
(define (RepaintRunnable.jclassValue) RepaintRunnable%)
(JR.registerType "RepaintRunnable" RepaintRunnable%)

(JR.registerClass! RepaintRunnable% ARunnable% #f)

(define (RepaintRunnable.jinit_1 this _canvas)
  (ARunnable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_canvas this _canvas))))
(define (RepaintRunnable.jnew_1 _canvas)
  (JR.clinitChain ARunnable%)
  (define this (new RepaintRunnable% [jclass "RepaintRunnable"]))
  (RepaintRunnable.jinit_1 this _canvas)
  this)



