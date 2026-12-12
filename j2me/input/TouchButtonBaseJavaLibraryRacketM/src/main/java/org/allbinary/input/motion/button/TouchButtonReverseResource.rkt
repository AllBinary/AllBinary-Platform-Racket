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

(define TouchButtonReverseResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonReverseResource")))
(define (TouchButtonReverseResource.jclassValue) TouchButtonReverseResource%)
(JR.registerType "TouchButtonReverseResource" TouchButtonReverseResource%)

(JR.registerClass! TouchButtonReverseResource% TouchButtonResource% #f)

(define TouchButtonReverseResource.jcell_instance 'jnone)
(define (TouchButtonReverseResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonReverseResource.jcell_instance 'jnone) (set! TouchButtonReverseResource.jcell_instance (TouchButtonReverseResource.jnew_0)))
  TouchButtonReverseResource.jcell_instance)
(define (TouchButtonReverseResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonReverseResource.jcell_instance value))

(define (TouchButtonReverseResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_reverse_64_by_64.png" "/touch_button_reverse_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonReverseResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonReverseResource% [jclass "TouchButtonReverseResource"]))
  (TouchButtonReverseResource.jinit_0 this)
  this)

(define (TouchButtonReverseResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonReverseResource.jstatic_instance)))))



