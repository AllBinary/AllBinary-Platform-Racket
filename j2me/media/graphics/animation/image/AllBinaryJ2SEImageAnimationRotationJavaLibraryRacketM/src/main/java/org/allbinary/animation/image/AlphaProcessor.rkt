#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./ModifierBaseProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ModifierBaseProcessor.rkt"))

(define AlphaProcessor%
  (class ModifierBaseProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AlphaProcessor")
    (define/override (jm_updateAlpha_5 _imageModifierUtil _originalImage _imageToShow _index _alpha)
    (let ()
      (let/ec jreturn
        (JR.send _imageModifierUtil jm_setAlpha_4 _originalImage _imageToShow _index _alpha))))))
(define (AlphaProcessor.jclassValue) AlphaProcessor%)
(JR.registerType "AlphaProcessor" AlphaProcessor%)

(JR.registerClass! AlphaProcessor% ModifierBaseProcessor% #f)

(define AlphaProcessor.jcell_instanceC 'jnone)
(define (AlphaProcessor.jstatic_instanceC)
  (JR.clinitChain ModifierBaseProcessor%)
  (when (eq? AlphaProcessor.jcell_instanceC 'jnone) (set! AlphaProcessor.jcell_instanceC (AlphaProcessor.jnew_0)))
  AlphaProcessor.jcell_instanceC)
(define (AlphaProcessor.jsetstatic_instanceC value)
  (JR.clinitChain ModifierBaseProcessor%) (set! AlphaProcessor.jcell_instanceC value))

(define (AlphaProcessor.jinit_0 this)
  (ModifierBaseProcessor.jinit_0 this)
  (void))
(define (AlphaProcessor.jnew_0)
  (JR.clinitChain ModifierBaseProcessor%)
  (define this (new AlphaProcessor% [jclass "AlphaProcessor"]))
  (AlphaProcessor.jinit_0 this)
  this)

(define (AlphaProcessor.jm_getInstance_0)
  (JR.clinitChain ModifierBaseProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (AlphaProcessor.jstatic_instanceC)))))



