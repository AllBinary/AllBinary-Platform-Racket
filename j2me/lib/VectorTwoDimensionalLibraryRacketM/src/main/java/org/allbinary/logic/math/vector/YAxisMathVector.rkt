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
  "./MathVector.rkt")
(lazy-require ["../../../../../org/allbinary/logic/math/BasicDecimal.rkt" (BasicDecimal.jnew_1)])
(lazy-require ["./YAxisMathVectorUtil.rkt" (YAxisMathVectorUtil.jm_calculate_2)])
(provide (all-defined-out))
(provide (all-from-out "./MathVector.rkt"))

(define YAxisMathVector%
  (class MathVector%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.math.vector.YAxisMathVector")
    (define/override (jm_getResult_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_resultBasicDecimal this)))))
    (define/public (jm_calculate_0)
    (let ([_result JR.null])
      (let/ec jreturn
        (set! _result (YAxisMathVectorUtil.jm_calculate_2 (JR.send (JR.send this jm_getMagnitude_0) jm_getUnscaled_0) (JR.send this jm_getDirection_0)))
        (JR.set-field! f_resultBasicDecimal this (BasicDecimal.jnew_1 _result)))))))
(define (YAxisMathVector.jclassValue) YAxisMathVector%)
(JR.registerType "YAxisMathVector" YAxisMathVector%)

(JR.registerClass! YAxisMathVector% MathVector% #f)

(define (YAxisMathVector.jinit_2 this _magnitudeBasicDecimal _direction)
  (MathVector.jinit_2 this _magnitudeBasicDecimal _direction)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_calculate_0))))
(define (YAxisMathVector.jnew_2 _magnitudeBasicDecimal _direction)
  (JR.clinitChain MathVector%)
  (define this (new YAxisMathVector% [jclass "YAxisMathVector"]))
  (YAxisMathVector.jinit_2 this _magnitudeBasicDecimal _direction)
  this)



