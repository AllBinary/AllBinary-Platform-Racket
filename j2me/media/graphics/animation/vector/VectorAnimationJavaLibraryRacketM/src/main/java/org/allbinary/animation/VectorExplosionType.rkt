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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define VectorExplosionType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.VectorExplosionType")))
(define (VectorExplosionType.jclassValue) VectorExplosionType%)
(JR.registerType "VectorExplosionType" VectorExplosionType%)

(define (VectorExplosionType.jinit_0 this)
  (void))
(define (VectorExplosionType.jnew_0)
  (define this (new VectorExplosionType% [jclass "VectorExplosionType"]))
  (VectorExplosionType.jinit_0 this)
  this)



