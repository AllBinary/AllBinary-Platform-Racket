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

(define TouchButtonStrafeRightResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonStrafeRightResource")))
(define (TouchButtonStrafeRightResource.jclassValue) TouchButtonStrafeRightResource%)
(JR.registerType "TouchButtonStrafeRightResource" TouchButtonStrafeRightResource%)

(JR.registerClass! TouchButtonStrafeRightResource% TouchButtonResource% #f)

(define TouchButtonStrafeRightResource.jcell_instance 'jnone)
(define (TouchButtonStrafeRightResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonStrafeRightResource.jcell_instance 'jnone) (set! TouchButtonStrafeRightResource.jcell_instance (TouchButtonStrafeRightResource.jnew_0)))
  TouchButtonStrafeRightResource.jcell_instance)
(define (TouchButtonStrafeRightResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonStrafeRightResource.jcell_instance value))

(define (TouchButtonStrafeRightResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_strafe_right_arrow_64_by_64.png" "/touch_button_strafe_right_arrow_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonStrafeRightResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonStrafeRightResource% [jclass "TouchButtonStrafeRightResource"]))
  (TouchButtonStrafeRightResource.jinit_0 this)
  this)

(define (TouchButtonStrafeRightResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonStrafeRightResource.jstatic_instance)))))



