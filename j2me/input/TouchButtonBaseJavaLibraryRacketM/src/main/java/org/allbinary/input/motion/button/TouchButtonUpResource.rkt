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

(define TouchButtonUpResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonUpResource")))
(define (TouchButtonUpResource.jclassValue) TouchButtonUpResource%)
(JR.registerType "TouchButtonUpResource" TouchButtonUpResource%)

(JR.registerClass! TouchButtonUpResource% TouchButtonResource% #f)

(define TouchButtonUpResource.jcell_instance 'jnone)
(define (TouchButtonUpResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonUpResource.jcell_instance 'jnone) (set! TouchButtonUpResource.jcell_instance (TouchButtonUpResource.jnew_0)))
  TouchButtonUpResource.jcell_instance)
(define (TouchButtonUpResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonUpResource.jcell_instance value))

(define (TouchButtonUpResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_up_arrow_64_by_64.png" "/touch_button_up_arrow_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonUpResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonUpResource% [jclass "TouchButtonUpResource"]))
  (TouchButtonUpResource.jinit_0 this)
  this)

(define (TouchButtonUpResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonUpResource.jstatic_instance)))))



