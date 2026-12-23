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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ModifierBaseProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ModifierBaseProcessor")
    (define/public (jm_updateColor_5 _imageModifierUtil _originalImage _imageToShow _index _basicColor)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_updateAlpha_5 _imageModifierUtil _originalImage _imageToShow _index _alpha)
    (let ()
      (let/ec jreturn (void))))))
(define (ModifierBaseProcessor.jclassValue) ModifierBaseProcessor%)
(JR.registerType "ModifierBaseProcessor" ModifierBaseProcessor%)

(define ModifierBaseProcessor.jcell_instance 'jnone)
(define (ModifierBaseProcessor.jstatic_instance)
  (when (eq? ModifierBaseProcessor.jcell_instance 'jnone) (set! ModifierBaseProcessor.jcell_instance (ModifierBaseProcessor.jnew_0)))
  ModifierBaseProcessor.jcell_instance)
(define (ModifierBaseProcessor.jsetstatic_instance value) (set! ModifierBaseProcessor.jcell_instance value))

(define (ModifierBaseProcessor.jinit_0 this)
  (void))
(define (ModifierBaseProcessor.jnew_0)
  (define this (new ModifierBaseProcessor% [jclass "ModifierBaseProcessor"]))
  (ModifierBaseProcessor.jinit_0 this)
  this)

(define (ModifierBaseProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ModifierBaseProcessor.jstatic_instance)))))



