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
  "./AlphaBaseProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AlphaBaseProcessor.rkt"))

(define AlphaProcessor%
  (class AlphaBaseProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AlphaProcessor")
    (define/override (jm_setAlpha_4 _imageModifierUtil _originalImage _imageToShow _alpha)
    (let ()
      (let/ec jreturn
        (JR.send _imageModifierUtil jm_setAlpha3_2 _imageToShow _alpha))))))
(define (AlphaProcessor.jclassValue) AlphaProcessor%)
(JR.registerType "AlphaProcessor" AlphaProcessor%)

(JR.registerClass! AlphaProcessor% AlphaBaseProcessor% #f)

(define AlphaProcessor.jcell_instanceC 'jnone)
(define (AlphaProcessor.jstatic_instanceC)
  (JR.clinitChain AlphaBaseProcessor%)
  (when (eq? AlphaProcessor.jcell_instanceC 'jnone) (set! AlphaProcessor.jcell_instanceC (AlphaProcessor.jnew_0)))
  AlphaProcessor.jcell_instanceC)
(define (AlphaProcessor.jsetstatic_instanceC value)
  (JR.clinitChain AlphaBaseProcessor%) (set! AlphaProcessor.jcell_instanceC value))

(define (AlphaProcessor.jinit_0 this)
  (AlphaBaseProcessor.jinit_0 this)
  (void))
(define (AlphaProcessor.jnew_0)
  (JR.clinitChain AlphaBaseProcessor%)
  (define this (new AlphaProcessor% [jclass "AlphaProcessor"]))
  (AlphaProcessor.jinit_0 this)
  this)

(define (AlphaProcessor.jm_getInstance_0)
  (JR.clinitChain AlphaBaseProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (AlphaProcessor.jstatic_instanceC)))))



