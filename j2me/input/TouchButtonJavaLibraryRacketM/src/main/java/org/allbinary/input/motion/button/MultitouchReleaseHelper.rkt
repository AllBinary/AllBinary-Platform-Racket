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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./ReleaseHelper.rkt")
(lazy-require ["./CancelTouchButtonInputFactory.rkt" (CancelTouchButtonInputFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ReleaseHelper.rkt"))

(define MultitouchReleaseHelper%
  (class ReleaseHelper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.MultitouchReleaseHelper")
    (define/override (jm_release_2 _touchButtonInput _deviceId)
    (let ([_cancelTouchButtonInput JR.null][_nextTouchButtonInput JR.null][_gameKeyEvent JR.null][_index JR.null])
      (let/ec jreturn
        (set! _cancelTouchButtonInput (JR.send (CancelTouchButtonInputFactory.jm_getInstance_0) jm_getCancel_1 _touchButtonInput))
        (set! _nextTouchButtonInput JR.null)
        (set! _gameKeyEvent JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton (JR.get-field f_touchButtonRecognizer this)) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _nextTouchButtonInput (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton (JR.get-field f_touchButtonRecognizer this)) jm_get_1 _index))
            (when (eq? _cancelTouchButtonInput _nextTouchButtonInput)
                (begin
                (set! _gameKeyEvent (JR.send _nextTouchButtonInput jm_getGameKeyEvent_0))
                (JR.send (JR.get-field f_upGameKeyEventHandler (JR.get-field f_touchButtonRecognizer this)) jm_fireEvent_1 _gameKeyEvent)
                (JR.send (JR.send (JR.get-field f_upGameKeyEventHandler (JR.get-field f_touchButtonRecognizer this)) jm_getInstanceForDevice_1 _deviceId) jm_fireEvent_1 _gameKeyEvent)
                (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton (JR.get-field f_touchButtonRecognizer this)) jm_removeAt_1 _index))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
(define (MultitouchReleaseHelper.jclassValue) MultitouchReleaseHelper%)
(JR.registerType "MultitouchReleaseHelper" MultitouchReleaseHelper%)

(JR.registerClass! MultitouchReleaseHelper% ReleaseHelper% #f)

(define (MultitouchReleaseHelper.jinit_1 this _touchButtonRecognizer)
  (ReleaseHelper.jinit_1 this _touchButtonRecognizer)
    (let ()
      (let/ec jreturn
        (void))))
(define (MultitouchReleaseHelper.jnew_1 _touchButtonRecognizer)
  (JR.clinitChain ReleaseHelper%)
  (define this (new MultitouchReleaseHelper% [jclass "MultitouchReleaseHelper"]))
  (MultitouchReleaseHelper.jinit_1 this _touchButtonRecognizer)
  this)



