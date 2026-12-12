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

(define TouchButtonGenericActionResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonGenericActionResource")))
(define (TouchButtonGenericActionResource.jclassValue) TouchButtonGenericActionResource%)
(JR.registerType "TouchButtonGenericActionResource" TouchButtonGenericActionResource%)

(JR.registerClass! TouchButtonGenericActionResource% TouchButtonResource% #f)

(define TouchButtonGenericActionResource.jcell_instance 'jnone)
(define (TouchButtonGenericActionResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonGenericActionResource.jcell_instance 'jnone) (set! TouchButtonGenericActionResource.jcell_instance (TouchButtonGenericActionResource.jnew_0)))
  TouchButtonGenericActionResource.jcell_instance)
(define (TouchButtonGenericActionResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonGenericActionResource.jcell_instance value))

(define (TouchButtonGenericActionResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_generic_action_64_by_64.png" "/touch_button_generic_action_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonGenericActionResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonGenericActionResource% [jclass "TouchButtonGenericActionResource"]))
  (TouchButtonGenericActionResource.jinit_0 this)
  this)

(define (TouchButtonGenericActionResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonGenericActionResource.jstatic_instance)))))



