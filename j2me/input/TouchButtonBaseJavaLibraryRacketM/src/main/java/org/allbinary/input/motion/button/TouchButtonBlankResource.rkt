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

(define TouchButtonBlankResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonBlankResource")))
(define (TouchButtonBlankResource.jclassValue) TouchButtonBlankResource%)
(JR.registerType "TouchButtonBlankResource" TouchButtonBlankResource%)

(JR.registerClass! TouchButtonBlankResource% TouchButtonResource% #f)

(define TouchButtonBlankResource.jcell_instance 'jnone)
(define (TouchButtonBlankResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonBlankResource.jcell_instance 'jnone) (set! TouchButtonBlankResource.jcell_instance (TouchButtonBlankResource.jnew_0)))
  TouchButtonBlankResource.jcell_instance)
(define (TouchButtonBlankResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonBlankResource.jcell_instance value))

(define (TouchButtonBlankResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_64_by_64.png" "/touch_button_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonBlankResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonBlankResource% [jclass "TouchButtonBlankResource"]))
  (TouchButtonBlankResource.jinit_0 this)
  this)

(define (TouchButtonBlankResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonBlankResource.jstatic_instance)))))



