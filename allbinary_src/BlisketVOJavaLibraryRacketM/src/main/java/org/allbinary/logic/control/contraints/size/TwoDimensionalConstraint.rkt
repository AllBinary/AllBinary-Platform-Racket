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
  "../../../../../../allbinary_java.rkt"
  "./TwoDimensionalConstraintInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TwoDimensionalConstraintInterface.rkt"))

(define TwoDimensionalConstraint%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint")
    (field [f_widthSizeConstraintInterface JR.null])
    (field [f_heightSizeConstraintInterface JR.null])
    (define/public (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_heightSizeConstraintInterface this)))))
    (define/public (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_widthSizeConstraintInterface this)))))
    (define/public (jm_setHeight_1 _heightSizeConstraintInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_heightSizeConstraintInterface this _heightSizeConstraintInterface))))
    (define/public (jm_setWidth_1 _widthSizeConstraintInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_widthSizeConstraintInterface this _widthSizeConstraintInterface))))))
(define (TwoDimensionalConstraint.jclassValue) TwoDimensionalConstraint%)
(JR.registerType "TwoDimensionalConstraint" TwoDimensionalConstraint%)

(define (TwoDimensionalConstraint.jinit_1 this _node)
    
    
    (let ()
      (let/ec jreturn (void))))
(define (TwoDimensionalConstraint.jnew_1 _node)
  (define this (new TwoDimensionalConstraint% [jclass "TwoDimensionalConstraint"]))
  (TwoDimensionalConstraint.jinit_1 this _node)
  this)



