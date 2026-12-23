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

(define AlphaBaseProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AlphaBaseProcessor")
    (define/public (jm_setAlpha_4 _imageModifierUtil _originalImage _imageToShow _alpha)
    (let ()
      (let/ec jreturn (void))))))
(define (AlphaBaseProcessor.jclassValue) AlphaBaseProcessor%)
(JR.registerType "AlphaBaseProcessor" AlphaBaseProcessor%)

(define AlphaBaseProcessor.jcell_instance 'jnone)
(define (AlphaBaseProcessor.jstatic_instance)
  (when (eq? AlphaBaseProcessor.jcell_instance 'jnone) (set! AlphaBaseProcessor.jcell_instance (AlphaBaseProcessor.jnew_0)))
  AlphaBaseProcessor.jcell_instance)
(define (AlphaBaseProcessor.jsetstatic_instance value) (set! AlphaBaseProcessor.jcell_instance value))

(define (AlphaBaseProcessor.jinit_0 this)
  (void))
(define (AlphaBaseProcessor.jnew_0)
  (define this (new AlphaBaseProcessor% [jclass "AlphaBaseProcessor"]))
  (AlphaBaseProcessor.jinit_0 this)
  this)

(define (AlphaBaseProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AlphaBaseProcessor.jstatic_instance)))))



