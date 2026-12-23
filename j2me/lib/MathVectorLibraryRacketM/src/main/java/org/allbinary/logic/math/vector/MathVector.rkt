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
  "../../../../../allbinary_java.rkt"
  "./MathVectorInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./MathVectorInterface.rkt"))

(define MathVector%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.math.vector.MathVector")
    (field [f_magnitudeBasicDecimal JR.null])
    (field [f_direction 0])
    (field [f_resultBasicDecimal JR.null])
    (define/public (jm_getMagnitude_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_magnitudeBasicDecimal this)))))
    (define/public (jm_getDirection_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_direction this)))))
    (define/public (jm_getResult_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_resultBasicDecimal this)))))))
(define (MathVector.jclassValue) MathVector%)
(JR.registerType "MathVector" MathVector%)

(define (MathVector.jinit_2 this _magnitudeBasicDecimal _direction)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_magnitudeBasicDecimal this _magnitudeBasicDecimal)
        (JR.set-field! f_direction this _direction))))
(define (MathVector.jnew_2 _magnitudeBasicDecimal _direction)
  (define this (new MathVector% [jclass "MathVector"]))
  (MathVector.jinit_2 this _magnitudeBasicDecimal _direction)
  this)



