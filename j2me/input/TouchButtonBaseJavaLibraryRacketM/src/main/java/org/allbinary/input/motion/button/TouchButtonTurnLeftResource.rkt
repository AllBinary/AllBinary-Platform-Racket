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
  "./TouchButtonResource.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TouchButtonResource.rkt"))

(define TouchButtonTurnLeftResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonTurnLeftResource")))
(define (TouchButtonTurnLeftResource.jclassValue) TouchButtonTurnLeftResource%)
(JR.registerType "TouchButtonTurnLeftResource" TouchButtonTurnLeftResource%)

(JR.registerClass! TouchButtonTurnLeftResource% TouchButtonResource% #f)

(define TouchButtonTurnLeftResource.jcell_instance 'jnone)
(define (TouchButtonTurnLeftResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonTurnLeftResource.jcell_instance 'jnone) (set! TouchButtonTurnLeftResource.jcell_instance (TouchButtonTurnLeftResource.jnew_0)))
  TouchButtonTurnLeftResource.jcell_instance)
(define (TouchButtonTurnLeftResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonTurnLeftResource.jcell_instance value))

(define (TouchButtonTurnLeftResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_turn_left_arrow_64_by_64.png" "/touch_button_turn_left_arrow_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonTurnLeftResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonTurnLeftResource% [jclass "TouchButtonTurnLeftResource"]))
  (TouchButtonTurnLeftResource.jinit_0 this)
  this)

(define (TouchButtonTurnLeftResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonTurnLeftResource.jstatic_instance)))))



