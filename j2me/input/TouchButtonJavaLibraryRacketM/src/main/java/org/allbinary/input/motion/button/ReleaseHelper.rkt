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
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ReleaseHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.ReleaseHelper")
    (field [f_touchButtonRecognizer JR.null])
    (define/public (jm_release_2 _touchButtonInput _deviceId)
    (let ([_nextTouchButtonInput JR.null][_gameKeyEvent JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nextTouchButtonInput JR.null)
        (set! _gameKeyEvent JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton (JR.get-field f_touchButtonRecognizer this)) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _nextTouchButtonInput (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton (JR.get-field f_touchButtonRecognizer this)) jm_get_1 _index))
            (set! _gameKeyEvent (JR.send _nextTouchButtonInput jm_getGameKeyEvent_0))
            (JR.send (JR.get-field f_upGameKeyEventHandler (JR.get-field f_touchButtonRecognizer this)) jm_fireEvent_1 _gameKeyEvent)
            (JR.send (JR.send (JR.get-field f_upGameKeyEventHandler (JR.get-field f_touchButtonRecognizer this)) jm_getInstanceForDevice_1 _deviceId) jm_fireEvent_1 _gameKeyEvent)
            (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton (JR.get-field f_touchButtonRecognizer this)) jm_removeAt_1 _index))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
(define (ReleaseHelper.jclassValue) ReleaseHelper%)
(JR.registerType "ReleaseHelper" ReleaseHelper%)

(define (ReleaseHelper.jinit_1 this _touchButtonRecognizer)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_touchButtonRecognizer this _touchButtonRecognizer))))
(define (ReleaseHelper.jnew_1 _touchButtonRecognizer)
  (define this (new ReleaseHelper% [jclass "ReleaseHelper"]))
  (ReleaseHelper.jinit_1 this _touchButtonRecognizer)
  this)



