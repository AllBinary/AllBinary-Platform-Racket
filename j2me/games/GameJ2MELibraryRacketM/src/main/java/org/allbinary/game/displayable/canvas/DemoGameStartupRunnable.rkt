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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/thread/ABRunnable.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/thread/ABRunnable.rkt"))

(define DemoGameStartupRunnable%
  (class ABRunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.DemoGameStartupRunnable")
    (field [f_logUtil JR.null])
    (field [f_demoCanvas JR.null])
    (define/override (jm_run_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send this jm_setRunning_1 #f)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (JR.send this jm_setRunning_1 #t)
            (JR.send (JR.get-field f_demoCanvas this) jm_stopGameDemo_0)
            (JR.send (JR.get-field f_demoCanvas this) jm_create_0)
            (JR.send (JR.get-field f_demoCanvas this) jm_start_0)
            (JR.send this jm_setRunning_1 #f)))))
    (define/override (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (DemoGameStartupRunnable.jstatic_TYPE)))))))
(define (DemoGameStartupRunnable.jclassValue) DemoGameStartupRunnable%)
(JR.registerType "DemoGameStartupRunnable" DemoGameStartupRunnable%)

(JR.registerClass! DemoGameStartupRunnable% ABRunnable% #f)

(define DemoGameStartupRunnable.jcell_TYPE 'jnone)
(define (DemoGameStartupRunnable.jstatic_TYPE)
  (JR.clinitChain ABRunnable%)
  (when (eq? DemoGameStartupRunnable.jcell_TYPE 'jnone) (set! DemoGameStartupRunnable.jcell_TYPE 4))
  DemoGameStartupRunnable.jcell_TYPE)
(define (DemoGameStartupRunnable.jsetstatic_TYPE value)
  (JR.clinitChain ABRunnable%) (set! DemoGameStartupRunnable.jcell_TYPE value))

(define (DemoGameStartupRunnable.jinit_1 this _demoCanvas)
  (ABRunnable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_demoCanvas this _demoCanvas))))
(define (DemoGameStartupRunnable.jnew_1 _demoCanvas)
  (JR.clinitChain ABRunnable%)
  (define this (new DemoGameStartupRunnable% [jclass "DemoGameStartupRunnable"]))
  (DemoGameStartupRunnable.jinit_1 this _demoCanvas)
  this)



