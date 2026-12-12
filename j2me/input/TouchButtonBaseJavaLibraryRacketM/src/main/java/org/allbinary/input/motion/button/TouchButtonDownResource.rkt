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

(define TouchButtonDownResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonDownResource")))
(define (TouchButtonDownResource.jclassValue) TouchButtonDownResource%)
(JR.registerType "TouchButtonDownResource" TouchButtonDownResource%)

(JR.registerClass! TouchButtonDownResource% TouchButtonResource% #f)

(define TouchButtonDownResource.jcell_instance 'jnone)
(define (TouchButtonDownResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonDownResource.jcell_instance 'jnone) (set! TouchButtonDownResource.jcell_instance (TouchButtonDownResource.jnew_0)))
  TouchButtonDownResource.jcell_instance)
(define (TouchButtonDownResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonDownResource.jcell_instance value))

(define (TouchButtonDownResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_down_arrow_64_by_64.png" "/touch_button_down_arrow_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonDownResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonDownResource% [jclass "TouchButtonDownResource"]))
  (TouchButtonDownResource.jinit_0 this)
  this)

(define (TouchButtonDownResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonDownResource.jstatic_instance)))))



