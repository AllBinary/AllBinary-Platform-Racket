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
;; package org.allbinary.input.motion.gesture

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/input/Input.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/Input.rkt"))

(define MotionGestureInput%
  (class Input%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gesture.MotionGestureInput")))
(define (MotionGestureInput.jclassValue) MotionGestureInput%)
(JR.registerType "MotionGestureInput" MotionGestureInput%)

(JR.registerClass! MotionGestureInput% Input% #f)

(define (MotionGestureInput.jinit_2 this _id _name)
  (Input.jinit_2 this _id _name)
    (let ([_inputFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _inputFactory (InputFactory.jm_getInstance_0))
        (JR.send _inputFactory jm_add_2 (JR.send this jm_getId_0) this))))
(define (MotionGestureInput.jnew_2 _id _name)
  (JR.clinitChain Input%)
  (define this (new MotionGestureInput% [jclass "MotionGestureInput"]))
  (MotionGestureInput.jinit_2 this _id _name)
  this)



