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
;; package org.allbinary.input.automation.actions.script.condition.processors.input

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../../java/lang/Character.rkt")
(lazy-require ["../../../../../../../../../abbot/tester/KeyStrokeMap.rkt" (KeyStrokeMap.jm_getChar_1)])
(lazy-require ["../../../../../../../../../org/allbinary/input/KeySingletonFactory.rkt" (KeySingletonFactory.jm_getArray_0)])
(provide (all-defined-out))

(define KeyCharDefaultComboBoxModelFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory")))
(define (KeyCharDefaultComboBoxModelFactory.jclassValue) KeyCharDefaultComboBoxModelFactory%)
(JR.registerType "KeyCharDefaultComboBoxModelFactory" KeyCharDefaultComboBoxModelFactory%)

(define (KeyCharDefaultComboBoxModelFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (KeyCharDefaultComboBoxModelFactory.jnew_0)
  (define this (new KeyCharDefaultComboBoxModelFactory% [jclass "KeyCharDefaultComboBoxModelFactory"]))
  (KeyCharDefaultComboBoxModelFactory.jinit_0 this)
  this)

(define (KeyCharDefaultComboBoxModelFactory.jm_getInstance_0)
    (let ([_defaultComboBoxModel JR.null][_keyArray JR.null][_nextKey JR.null][_keyStroke JR.null][_keyChar JR.null][_index JR.null])
      (let/ec jreturn
        (set! _defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (set! _keyArray (KeySingletonFactory.jm_getArray_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _keyArray))
                (let/ec jcontinue
            (set! _nextKey (vector-ref _keyArray _index))
            (set! _keyStroke (KeyStroke.jm_getKeyStroke_2 (JR.i32 (JR.toIntegral _nextKey)) 0))
            (set! _keyChar (KeyStrokeMap.jm_getChar_1 _keyStroke))
            (JR.send _defaultComboBoxModel jm_addElement_1 (JR.charString _keyChar)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _defaultComboBoxModel))))



