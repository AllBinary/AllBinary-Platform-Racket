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
(lazy-require ["../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GameRunnable.rkt"))

(define GameFrameRunnable%
  (class GameRunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.GameFrameRunnable")
    (field [f_logUtil JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_allBinaryGameCanvas JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (define/override (jm_run_0)
    (let ([_allBinaryGameCanvas JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (set! _allBinaryGameCanvas (JR.get-field f_allBinaryGameCanvas this))
            (JR.send (JR.send _allBinaryGameCanvas jm_getLoopTimeHelperP_0) jm_setStartTime_1 (JR.send (JR.get-field f_gameTickTimeDelayHelper this) jm_setStartTime_0))
            (JR.send (JR.get-field f_gameTickDisplayInfoSingleton this) jm_update_0)
            (JR.send _allBinaryGameCanvas jm_processGame_0)
            (when (or (not (JR.send _allBinaryGameCanvas jm_isRunning_0)) (JR.send _allBinaryGameCanvas jm_isPaused_0))
                (begin
                (JR.send _allBinaryGameCanvas jm_notifyDonePainting_0)))))))))
(define (GameFrameRunnable.jclassValue) GameFrameRunnable%)
(JR.registerType "GameFrameRunnable" GameFrameRunnable%)

(JR.registerClass! GameFrameRunnable% GameRunnable% #f)

(define (GameFrameRunnable.jinit_1 this _allBinaryGameCanvas)
  (GameRunnable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allBinaryGameCanvas this _allBinaryGameCanvas))))
(define (GameFrameRunnable.jnew_1 _allBinaryGameCanvas)
  (JR.clinitChain GameRunnable%)
  (define this (new GameFrameRunnable% [jclass "GameFrameRunnable"]))
  (GameFrameRunnable.jinit_1 this _allBinaryGameCanvas)
  this)



