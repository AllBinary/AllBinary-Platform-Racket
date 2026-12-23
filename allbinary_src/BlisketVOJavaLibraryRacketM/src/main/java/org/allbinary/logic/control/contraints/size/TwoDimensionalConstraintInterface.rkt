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
;; package org.allbinary.logic.control.contraints.size

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TwoDimensionalConstraintInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface")
    (define/public (jm_getHeight_0)
      (raise (JR.newException "AbstractMethodError" "getHeight")))
    (define/public (jm_getWidth_0)
      (raise (JR.newException "AbstractMethodError" "getWidth")))
    (define/public (jm_setHeight_1 _heightSizeConstraintInterface)
      (raise (JR.newException "AbstractMethodError" "setHeight")))
    (define/public (jm_setWidth_1 _widthSizeConstraintInterface)
      (raise (JR.newException "AbstractMethodError" "setWidth")))))
(define (TwoDimensionalConstraintInterface.jclassValue) TwoDimensionalConstraintInterface%)
(JR.registerType "TwoDimensionalConstraintInterface" TwoDimensionalConstraintInterface%)

(define (TwoDimensionalConstraintInterface.jinit_0 this)
  (void))
(define (TwoDimensionalConstraintInterface.jnew_0)
  (define this (new TwoDimensionalConstraintInterface% [jclass "TwoDimensionalConstraintInterface"]))
  (TwoDimensionalConstraintInterface.jinit_0 this)
  this)



