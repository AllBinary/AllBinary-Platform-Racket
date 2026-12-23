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
;; package org.allbinary.logic.math.vector

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MathVectorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.math.vector.MathVectorInterface")
    (define/public (jm_getDirection_0)
      (raise (JR.newException "AbstractMethodError" "getDirection")))
    (define/public (jm_getMagnitude_0)
      (raise (JR.newException "AbstractMethodError" "getMagnitude")))
    (define/public (jm_getResult_0)
      (raise (JR.newException "AbstractMethodError" "getResult")))))
(define (MathVectorInterface.jclassValue) MathVectorInterface%)
(JR.registerType "MathVectorInterface" MathVectorInterface%)

(define (MathVectorInterface.jinit_0 this)
  (void))
(define (MathVectorInterface.jnew_0)
  (define this (new MathVectorInterface% [jclass "MathVectorInterface"]))
  (MathVectorInterface.jinit_0 this)
  this)



