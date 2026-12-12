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

(define TouchButtonStartResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonStartResource")))
(define (TouchButtonStartResource.jclassValue) TouchButtonStartResource%)
(JR.registerType "TouchButtonStartResource" TouchButtonStartResource%)

(JR.registerClass! TouchButtonStartResource% TouchButtonResource% #f)

(define TouchButtonStartResource.jcell_instance 'jnone)
(define (TouchButtonStartResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonStartResource.jcell_instance 'jnone) (set! TouchButtonStartResource.jcell_instance (TouchButtonStartResource.jnew_0)))
  TouchButtonStartResource.jcell_instance)
(define (TouchButtonStartResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonStartResource.jcell_instance value))

(define (TouchButtonStartResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_start_64_by_64.png" "/touch_button_start_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonStartResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonStartResource% [jclass "TouchButtonStartResource"]))
  (TouchButtonStartResource.jinit_0 this)
  this)

(define (TouchButtonStartResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonStartResource.jstatic_instance)))))



