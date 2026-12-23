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
  "../../../../../../../../../java/util/Set.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define InputAutomationTypeDefaultComboBoxModelFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeDefaultComboBoxModelFactory")))
(define (InputAutomationTypeDefaultComboBoxModelFactory.jclassValue) InputAutomationTypeDefaultComboBoxModelFactory%)
(JR.registerType "InputAutomationTypeDefaultComboBoxModelFactory" InputAutomationTypeDefaultComboBoxModelFactory%)

(define (InputAutomationTypeDefaultComboBoxModelFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationTypeDefaultComboBoxModelFactory.jnew_0)
  (define this (new InputAutomationTypeDefaultComboBoxModelFactory% [jclass "InputAutomationTypeDefaultComboBoxModelFactory"]))
  (InputAutomationTypeDefaultComboBoxModelFactory.jinit_0 this)
  this)

(define (InputAutomationTypeDefaultComboBoxModelFactory.jm_getInstance_0)
    (let ([_defaultComboBoxModel JR.null][_set JR.null][_nameArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (set! _set (JR.send (JR.send (InputRobotFactory.jm_getInstance_0) jm_get_0) jm_keySet_0))
        (set! _nameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _nameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _defaultComboBoxModel jm_addElement_1 (vector-ref _nameArray _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _defaultComboBoxModel))))



