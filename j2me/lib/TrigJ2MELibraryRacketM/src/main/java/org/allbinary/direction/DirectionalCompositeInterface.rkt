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
;; package org.allbinary.direction

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DirectionalCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.direction.DirectionalCompositeInterface")
    (define/public (jm_getDirectionalInterface_0)
      (raise (JR.newException "AbstractMethodError" "getDirectionalInterface")))))
(define (DirectionalCompositeInterface.jclassValue) DirectionalCompositeInterface%)
(JR.registerType "DirectionalCompositeInterface" DirectionalCompositeInterface%)

(define (DirectionalCompositeInterface.jinit_0 this)
  (void))
(define (DirectionalCompositeInterface.jnew_0)
  (define this (new DirectionalCompositeInterface% [jclass "DirectionalCompositeInterface"]))
  (DirectionalCompositeInterface.jinit_0 this)
  this)



