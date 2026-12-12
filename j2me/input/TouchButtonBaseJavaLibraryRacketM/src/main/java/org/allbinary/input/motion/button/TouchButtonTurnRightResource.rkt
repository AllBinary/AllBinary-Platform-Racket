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

(define TouchButtonTurnRightResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonTurnRightResource")))
(define (TouchButtonTurnRightResource.jclassValue) TouchButtonTurnRightResource%)
(JR.registerType "TouchButtonTurnRightResource" TouchButtonTurnRightResource%)

(JR.registerClass! TouchButtonTurnRightResource% TouchButtonResource% #f)

(define TouchButtonTurnRightResource.jcell_instance 'jnone)
(define (TouchButtonTurnRightResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonTurnRightResource.jcell_instance 'jnone) (set! TouchButtonTurnRightResource.jcell_instance (TouchButtonTurnRightResource.jnew_0)))
  TouchButtonTurnRightResource.jcell_instance)
(define (TouchButtonTurnRightResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonTurnRightResource.jcell_instance value))

(define (TouchButtonTurnRightResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_turn_right_arrow_64_by_64.png" "/touch_button_turn_right_arrow_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonTurnRightResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonTurnRightResource% [jclass "TouchButtonTurnRightResource"]))
  (TouchButtonTurnRightResource.jinit_0 this)
  this)

(define (TouchButtonTurnRightResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonTurnRightResource.jstatic_instance)))))



