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

(define ScaleBaseProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ScaleBaseProcessor")
    (define/public (jm_update_8 _originalImage _originalImageArray _imageToShowArray _index _scaleX _scaleY _maxScaleX _maxScaleY)
    (let ()
      (let/ec jreturn (void))))))
(define (ScaleBaseProcessor.jclassValue) ScaleBaseProcessor%)
(JR.registerType "ScaleBaseProcessor" ScaleBaseProcessor%)

(define ScaleBaseProcessor.jcell_instance 'jnone)
(define (ScaleBaseProcessor.jstatic_instance)
  (when (eq? ScaleBaseProcessor.jcell_instance 'jnone) (set! ScaleBaseProcessor.jcell_instance (ScaleBaseProcessor.jnew_0)))
  ScaleBaseProcessor.jcell_instance)
(define (ScaleBaseProcessor.jsetstatic_instance value) (set! ScaleBaseProcessor.jcell_instance value))

(define (ScaleBaseProcessor.jinit_0 this)
  (void))
(define (ScaleBaseProcessor.jnew_0)
  (define this (new ScaleBaseProcessor% [jclass "ScaleBaseProcessor"]))
  (ScaleBaseProcessor.jinit_0 this)
  this)

(define (ScaleBaseProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ScaleBaseProcessor.jstatic_instance)))))



