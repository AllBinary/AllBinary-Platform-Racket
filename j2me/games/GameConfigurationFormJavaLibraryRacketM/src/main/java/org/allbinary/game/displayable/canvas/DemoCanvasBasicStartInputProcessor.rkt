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
  "./BasicMenuInputProcessor.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/NullCanvas.rkt" (NullCanvas.jstatic_NULL_CANVAS)])
(lazy-require ["../../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/GameInputStrings.rkt" (GameInputStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicMenuInputProcessor.rkt"))

(define DemoCanvasBasicStartInputProcessor%
  (class BasicMenuInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.DemoCanvasBasicStartInputProcessor")
    (define/override (jm_processInputList_0)
    (let ([_list JR.null][_size JR.null][_gameKeyEvent JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (JR.send this jm_getGameKeyEventList_0))
        (set! _size (JR.send _list jm_size_0))
        (set! _gameKeyEvent JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _gameKeyEvent (vector-ref (JR.get-field f_objectArray _list) _index))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Start GameKey: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _gameKeyEvent)) jm_toString_0) this (JR.get-field f_PROCESS_INPUT (GameInputStrings.jm_getInstance_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.send (JR.send this jm_getCanvas_0) jm_getCustomCommandListener_0) jm_commandAction_2 (JR.get-field f_START_COMMAND (GameCommandsFactory.jm_getInstance_0)) (NullCanvas.jstatic_NULL_CANVAS))
        (jreturn _size))))))
(define (DemoCanvasBasicStartInputProcessor.jclassValue) DemoCanvasBasicStartInputProcessor%)
(JR.registerType "DemoCanvasBasicStartInputProcessor" DemoCanvasBasicStartInputProcessor%)

(JR.registerClass! DemoCanvasBasicStartInputProcessor% BasicMenuInputProcessor% #f)

(define (DemoCanvasBasicStartInputProcessor.jinit_2 this _gameKeyEventList _gameCanvas)
  (BasicMenuInputProcessor.jinit_3 this _gameKeyEventList (JR.i32 (- 1)) _gameCanvas)
    (let ()
      (let/ec jreturn
        (void))))
(define (DemoCanvasBasicStartInputProcessor.jnew_2 _gameKeyEventList _gameCanvas)
  (JR.clinitChain BasicMenuInputProcessor%)
  (define this (new DemoCanvasBasicStartInputProcessor% [jclass "DemoCanvasBasicStartInputProcessor"]))
  (DemoCanvasBasicStartInputProcessor.jinit_2 this _gameKeyEventList _gameCanvas)
  this)



