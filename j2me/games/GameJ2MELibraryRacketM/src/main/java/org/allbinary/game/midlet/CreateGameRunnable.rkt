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
;; package org.allbinary.game.midlet

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory.rkt" (MyCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./DemoGameMidletEvent.rkt" (DemoGameMidletEvent.jnew_2)])
(lazy-require ["./DemoGameMidletStateFactory.rkt" (DemoGameMidletStateFactory.jm_getInstance_0)])
(lazy-require ["./DemoGameMidletEventHandler.rkt" (DemoGameMidletEventHandler.jm_getInstance_0)])
(provide (all-defined-out))

(define CreateGameRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.CreateGameRunnable")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_demoGameMidlet JR.null])
    (field [f_hashtable JR.null])
    (field [f_startGameMidletEvent JR.null])
    (define/public (jm_run_0)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START_RUNNABLE (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (JR.send (JR.get-field f_demoGameMidlet this) jm_commandAction_2 (JR.get-field f_SET_DISPLAYABLE (MyCommandsFactory.jm_getInstance_0)) _progressCanvas)
            (JR.send (JR.get-field f_demoGameMidlet this) jm_stopGameCanvasRunnableInterface_0)
            (JR.send (JR.get-field f_demoGameMidlet this) jm_setGameCanvasRunnableInterface_1 (JR.send (JR.get-field f_demoGameMidlet this) jm_createGameCanvasRunnableInterface_0))
            (JR.send (JR.send (JR.get-field f_demoGameMidlet this) jm_getGameCanvasRunnableInterface_0) jm_setLoadStateHashtable_1 (JR.get-field f_hashtable this))
            (JR.send (JR.get-field f_demoGameMidlet this) jm_startGameCanvasRunnableInterface_0)
            (JR.send (DemoGameMidletEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_startGameMidletEvent this))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END_RUNNABLE (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (CreateGameRunnable.jclassValue) CreateGameRunnable%)
(JR.registerType "CreateGameRunnable" CreateGameRunnable%)

(define (CreateGameRunnable.jinit_2 this _demoGameMidlet _hashtable)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_demoGameMidlet this _demoGameMidlet)
        (JR.set-field! f_hashtable this _hashtable)
        (JR.set-field! f_startGameMidletEvent this (DemoGameMidletEvent.jnew_2 this (JR.get-field f_START_GAME (DemoGameMidletStateFactory.jm_getInstance_0)))))))
(define (CreateGameRunnable.jnew_2 _demoGameMidlet _hashtable)
  (define this (new CreateGameRunnable% [jclass "CreateGameRunnable"]))
  (CreateGameRunnable.jinit_2 this _demoGameMidlet _hashtable)
  this)



