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

(define ChangeColorProcessor%
  (class ModifierBaseProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ChangeColorProcessor")
    (define/override (jm_updateColor_5 _imageModifierUtil _originalImage _imageToShow _index _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send _imageModifierUtil jm_changeColor_4 _originalImage _imageToShow _index _basicColor))))))
(define (ChangeColorProcessor.jclassValue) ChangeColorProcessor%)
(JR.registerType "ChangeColorProcessor" ChangeColorProcessor%)

(JR.registerClass! ChangeColorProcessor% ModifierBaseProcessor% #f)

(define ChangeColorProcessor.jcell_instanceC 'jnone)
(define (ChangeColorProcessor.jstatic_instanceC)
  (JR.clinitChain ModifierBaseProcessor%)
  (when (eq? ChangeColorProcessor.jcell_instanceC 'jnone) (set! ChangeColorProcessor.jcell_instanceC (ChangeColorProcessor.jnew_0)))
  ChangeColorProcessor.jcell_instanceC)
(define (ChangeColorProcessor.jsetstatic_instanceC value)
  (JR.clinitChain ModifierBaseProcessor%) (set! ChangeColorProcessor.jcell_instanceC value))

(define (ChangeColorProcessor.jinit_0 this)
  (ModifierBaseProcessor.jinit_0 this)
  (void))
(define (ChangeColorProcessor.jnew_0)
  (JR.clinitChain ModifierBaseProcessor%)
  (define this (new ChangeColorProcessor% [jclass "ChangeColorProcessor"]))
  (ChangeColorProcessor.jinit_0 this)
  this)

(define (ChangeColorProcessor.jm_getInstance_0)
  (JR.clinitChain ModifierBaseProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (ChangeColorProcessor.jstatic_instanceC)))))



