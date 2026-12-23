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
  "./GameRunnable.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GameRunnable.rkt"))

(define DemoGameRunnable%
  (class GameRunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.DemoGameRunnable")
    (field [f_logUtil JR.null])
    (field [f_demoCanvas JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (define/override (jm_run_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (JR.send (JR.send (JR.get-field f_demoCanvas this) jm_getLoopTimeHelperP_0) jm_setStartTime_1 (JR.send (JR.get-field f_gameTickTimeDelayHelper this) jm_setStartTime_0))
            (JR.send (JR.get-field f_demoCanvas this) jm_processGame_0)))))
    (define/override (jm_processLoopSleep_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_demoCanvas this) jm_processLoopSleep_0))))))
(define (DemoGameRunnable.jclassValue) DemoGameRunnable%)
(JR.registerType "DemoGameRunnable" DemoGameRunnable%)

(JR.registerClass! DemoGameRunnable% GameRunnable% #f)

(define (DemoGameRunnable.jinit_1 this _demoCanvas)
  (GameRunnable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_demoCanvas this _demoCanvas))))
(define (DemoGameRunnable.jnew_1 _demoCanvas)
  (JR.clinitChain GameRunnable%)
  (define this (new DemoGameRunnable% [jclass "DemoGameRunnable"]))
  (DemoGameRunnable.jinit_1 this _demoCanvas)
  this)



