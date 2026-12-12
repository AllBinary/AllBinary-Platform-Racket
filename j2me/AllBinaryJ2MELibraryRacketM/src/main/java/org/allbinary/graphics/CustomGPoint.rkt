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
;; package org.allbinary.graphics

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./GPoint.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GPoint.rkt"))

(define CustomGPoint%
  (class GPoint%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.CustomGPoint")
    (field [f_cx 0])
    (field [f_cy 0])
    (field [f_cz 0])
    (define/public (jm_setX_1 _x)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cx this _x))))
    (define/override (jm_getX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cx this)))))
    (define/public (jm_setY_1 _y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cy this _y))))
    (define/override (jm_getY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cy this)))))
    (define/public (jm_setZ_1 _z)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cz this _z))))
    (define/override (jm_getZ_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cz this)))))))
(define (CustomGPoint.jclassValue) CustomGPoint%)
(JR.registerType "CustomGPoint" CustomGPoint%)

(JR.registerClass! CustomGPoint% GPoint% #f)

(define CustomGPoint.jcell_NULL_CUSTOM_POINT 'jnone)
(define (CustomGPoint.jstatic_NULL_CUSTOM_POINT)
  (JR.clinitChain GPoint%)
  (when (eq? CustomGPoint.jcell_NULL_CUSTOM_POINT 'jnone) (set! CustomGPoint.jcell_NULL_CUSTOM_POINT (CustomGPoint.jnew_3 0 0 0)))
  CustomGPoint.jcell_NULL_CUSTOM_POINT)
(define (CustomGPoint.jsetstatic_NULL_CUSTOM_POINT value)
  (JR.clinitChain GPoint%) (set! CustomGPoint.jcell_NULL_CUSTOM_POINT value))

(define (CustomGPoint.jinit_3 this _x _y _z)
  (GPoint.jinit_3 this _x _y _z)
    
    
    
    (let ()
      (let/ec jreturn
        (void))))
(define (CustomGPoint.jnew_3 _x _y _z)
  (JR.clinitChain GPoint%)
  (define this (new CustomGPoint% [jclass "CustomGPoint"]))
  (CustomGPoint.jinit_3 this _x _y _z)
  this)

(define (CustomGPoint.jm_getInstance_1 _point)
  (JR.clinitChain GPoint%)
    (let ()
      (let/ec jreturn
        (jreturn (CustomGPoint.jnew_3 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0) (JR.send _point jm_getZ_0))))))

(define (CustomGPoint.jm_getInstance3_2 _x _y)
  (JR.clinitChain GPoint%)
    (let ()
      (let/ec jreturn
        (jreturn (CustomGPoint.jnew_3 _x _y 3)))))



