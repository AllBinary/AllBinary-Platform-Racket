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
;; package org.allbinary.logic.control.contraints

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MinMaxDoubleConstraintInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.contraints.MinMaxDoubleConstraintInterface")
    (define/public (jm_getMax_0)
      (raise (JR.newException "AbstractMethodError" "getMax")))
    (define/public (jm_getMin_0)
      (raise (JR.newException "AbstractMethodError" "getMin")))
    (define/public (jm_setMax_1 _max)
      (raise (JR.newException "AbstractMethodError" "setMax")))
    (define/public (jm_setMin_1 _min)
      (raise (JR.newException "AbstractMethodError" "setMin")))))
(define (MinMaxDoubleConstraintInterface.jclassValue) MinMaxDoubleConstraintInterface%)
(JR.registerType "MinMaxDoubleConstraintInterface" MinMaxDoubleConstraintInterface%)

(define (MinMaxDoubleConstraintInterface.jinit_0 this)
  (void))
(define (MinMaxDoubleConstraintInterface.jnew_0)
  (define this (new MinMaxDoubleConstraintInterface% [jclass "MinMaxDoubleConstraintInterface"]))
  (MinMaxDoubleConstraintInterface.jinit_0 this)
  this)



