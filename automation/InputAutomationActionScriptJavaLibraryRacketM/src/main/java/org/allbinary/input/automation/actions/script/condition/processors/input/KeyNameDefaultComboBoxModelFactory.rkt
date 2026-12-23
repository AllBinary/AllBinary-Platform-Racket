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
  "../../../../../../../../../java/awt/event/KeyEvent.rkt"
  "../../../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/input/KeySingletonFactory.rkt" (KeySingletonFactory.jm_getArray_0)])
(provide (all-defined-out))

(define KeyNameDefaultComboBoxModelFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory")))
(define (KeyNameDefaultComboBoxModelFactory.jclassValue) KeyNameDefaultComboBoxModelFactory%)
(JR.registerType "KeyNameDefaultComboBoxModelFactory" KeyNameDefaultComboBoxModelFactory%)

(define (KeyNameDefaultComboBoxModelFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (KeyNameDefaultComboBoxModelFactory.jnew_0)
  (define this (new KeyNameDefaultComboBoxModelFactory% [jclass "KeyNameDefaultComboBoxModelFactory"]))
  (KeyNameDefaultComboBoxModelFactory.jinit_0 this)
  this)

(define (KeyNameDefaultComboBoxModelFactory.jm_getInstance_0)
    (let ([_defaultComboBoxModel JR.null][_keyArray JR.null][_keyAsString JR.null][_index JR.null])
      (let/ec jreturn
        (set! _defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (set! _keyArray (KeySingletonFactory.jm_getArray_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _keyArray))
                (let/ec jcontinue
            (set! _keyAsString (KeyEvent.jm_getKeyText_1 (vector-ref _keyArray _index)))
            (JR.send _defaultComboBoxModel jm_addElement_1 _keyAsString))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _defaultComboBoxModel))))



