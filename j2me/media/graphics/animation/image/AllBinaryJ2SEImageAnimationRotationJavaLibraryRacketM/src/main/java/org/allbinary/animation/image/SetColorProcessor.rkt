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

(define SetColorProcessor%
  (class ModifierBaseProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.SetColorProcessor")
    (define/override (jm_updateColor_5 _imageModifierUtil _originalImage _imageToShow _index _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send _imageModifierUtil jm_setColor_4 _originalImage _imageToShow _index _basicColor))))))
(define (SetColorProcessor.jclassValue) SetColorProcessor%)
(JR.registerType "SetColorProcessor" SetColorProcessor%)

(JR.registerClass! SetColorProcessor% ModifierBaseProcessor% #f)

(define SetColorProcessor.jcell_instanceC 'jnone)
(define (SetColorProcessor.jstatic_instanceC)
  (JR.clinitChain ModifierBaseProcessor%)
  (when (eq? SetColorProcessor.jcell_instanceC 'jnone) (set! SetColorProcessor.jcell_instanceC (SetColorProcessor.jnew_0)))
  SetColorProcessor.jcell_instanceC)
(define (SetColorProcessor.jsetstatic_instanceC value)
  (JR.clinitChain ModifierBaseProcessor%) (set! SetColorProcessor.jcell_instanceC value))

(define (SetColorProcessor.jinit_0 this)
  (ModifierBaseProcessor.jinit_0 this)
  (void))
(define (SetColorProcessor.jnew_0)
  (JR.clinitChain ModifierBaseProcessor%)
  (define this (new SetColorProcessor% [jclass "SetColorProcessor"]))
  (SetColorProcessor.jinit_0 this)
  this)

(define (SetColorProcessor.jm_getInstance_0)
  (JR.clinitChain ModifierBaseProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (SetColorProcessor.jstatic_instanceC)))))



