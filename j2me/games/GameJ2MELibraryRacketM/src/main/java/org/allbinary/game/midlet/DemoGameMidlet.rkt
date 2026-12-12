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
  "./GameMidlet.rkt")
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/PrimaryThreadPool.rkt" (PrimaryThreadPool.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/NullGameCanvasRunnable.rkt" (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)])
(lazy-require ["./DemoRunnable.rkt" (DemoRunnable.jnew_1)])
(lazy-require ["./CreateGameRunnable.rkt" (CreateGameRunnable.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./GameMidlet.rkt"))

(define DemoGameMidlet%
  (class GameMidlet%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.DemoGameMidlet")
    (define/public (jm_isContinue_0)
    (let ([_hashtable JR.null])
      (let/ec jreturn
        (set! _hashtable (JR.send this jm_getStartStateHashtable_0))
        (if (and (not (JR.null? _hashtable)) (> (JR.send _hashtable jm_size_0) 0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_getHighestLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn 1))))
    (define/public (jm_createDemoGameCanvasRunnableInterface_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)) this (JR.get-field f_CREATE (JR.get-field f_commonStrings this)))
        (jreturn (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))))
    (define/public (jm_createGameCanvasRunnable_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_createGameCanvasRunnableInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createGameCanvasRunnable_1 (JR.send this jm_createGameLayerManager_0))))))
    (define/public (jm_demoSetup_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_postDemoSetup_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_setDemo_0)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "setDemo")
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (JR.send _progressCanvas jm_start_0)
        (JR.send (PrimaryThreadPool.jm_getInstance_0) jm_runTask_1 (DemoRunnable.jnew_1 this)))))
    (define/override (jm_createGame_0)
    (let ([_CREATE_GAME JR.null][_progressCanvas JR.null][_hashtable JR.null])
      (let/ec jreturn
        (set! _CREATE_GAME "createGame")
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this _CREATE_GAME)
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (JR.send _progressCanvas jm_start_0)
        (set! _hashtable (JR.send this jm_getStartStateHashtable_0))
        (JR.send this jm_setStartStateHashtable_1 (JR.get-field f_NULL_TABLE (StdUtil.jm_getInstance_0)))
        (JR.send (PrimaryThreadPool.jm_getInstance_0) jm_runTask_1 (CreateGameRunnable.jnew_2 this _hashtable))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this _CREATE_GAME))))
    (define/public (jm_isReady_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
(define (DemoGameMidlet.jclassValue) DemoGameMidlet%)
(JR.registerType "DemoGameMidlet" DemoGameMidlet%)

(JR.registerClass! DemoGameMidlet% GameMidlet% #f)

(define (DemoGameMidlet.jinit_1 this _clientInformationFactory)
  (GameMidlet.jinit_1 this _clientInformationFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (DemoGameMidlet.jnew_1 _clientInformationFactory)
  (JR.clinitChain GameMidlet%)
  (define this (new DemoGameMidlet% [jclass "DemoGameMidlet"]))
  (DemoGameMidlet.jinit_1 this _clientInformationFactory)
  this)



