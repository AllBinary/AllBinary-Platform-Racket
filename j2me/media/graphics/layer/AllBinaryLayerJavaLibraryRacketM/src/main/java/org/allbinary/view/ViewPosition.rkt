#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.view

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./ViewPositionBase.rkt")
(lazy-require ["../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(provide (all-defined-out))
(provide (all-from-out "./ViewPositionBase.rkt"))

(define ViewPosition%
  (class ViewPositionBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.view.ViewPosition")
    (field [f_allbinaryLayer JR.null])
    (define/override (jm_getX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_allbinaryLayer this) jm_getXP_0)))))
    (define/override (jm_getY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_allbinaryLayer this) jm_getYP_0)))))
    (define/override (jm_getZ_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_allbinaryLayer this) jm_getZP_0)))))
    (define/override (jm_getX2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_getX_0) (JR.send (JR.get-field f_allbinaryLayer this) jm_getWidth_0)))))))
    (define/override (jm_getY2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_getY_0) (JR.send (JR.get-field f_allbinaryLayer this) jm_getHeight_0)))))))
    (define/override (jm_getZ2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.i64 (+ (JR.send this jm_getZ_0) (JR.send (JR.get-field f_allbinaryLayer this) jm_getDepth_0))))))))
    (define/override (jm_setAllbinaryLayer_1 _allbinaryLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allbinaryLayer this _allbinaryLayer))))))
(define (ViewPosition.jclassValue) ViewPosition%)
(JR.registerType "ViewPosition" ViewPosition%)

(JR.registerClass! ViewPosition% ViewPositionBase% #f)

(define (ViewPosition.jinit_3 this _x _y _z)
  (ViewPositionBase.jinit_3 this _x _y _z)
    (set-field! f_allbinaryLayer this (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    (let ()
      (let/ec jreturn
        (void))))
(define (ViewPosition.jnew_3 _x _y _z)
  (JR.clinitChain ViewPositionBase%)
  (define this (new ViewPosition% [jclass "ViewPosition"]))
  (ViewPosition.jinit_3 this _x _y _z)
  this)

(define (ViewPosition.jm_getInstanceD_0)
  (JR.clinitChain ViewPositionBase%)
    (let ()
      (let/ec jreturn
        (jreturn (ViewPosition.jnew_3 0 0 0)))))



