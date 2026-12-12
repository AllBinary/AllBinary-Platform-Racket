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

(define TouchButtonStrafeLeftResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonStrafeLeftResource")))
(define (TouchButtonStrafeLeftResource.jclassValue) TouchButtonStrafeLeftResource%)
(JR.registerType "TouchButtonStrafeLeftResource" TouchButtonStrafeLeftResource%)

(JR.registerClass! TouchButtonStrafeLeftResource% TouchButtonResource% #f)

(define TouchButtonStrafeLeftResource.jcell_instance 'jnone)
(define (TouchButtonStrafeLeftResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonStrafeLeftResource.jcell_instance 'jnone) (set! TouchButtonStrafeLeftResource.jcell_instance (TouchButtonStrafeLeftResource.jnew_0)))
  TouchButtonStrafeLeftResource.jcell_instance)
(define (TouchButtonStrafeLeftResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonStrafeLeftResource.jcell_instance value))

(define (TouchButtonStrafeLeftResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_strafe_left_arrow_64_by_64.png" "/touch_button_strafe_left_arrow_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonStrafeLeftResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonStrafeLeftResource% [jclass "TouchButtonStrafeLeftResource"]))
  (TouchButtonStrafeLeftResource.jinit_0 this)
  this)

(define (TouchButtonStrafeLeftResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonStrafeLeftResource.jstatic_instance)))))



