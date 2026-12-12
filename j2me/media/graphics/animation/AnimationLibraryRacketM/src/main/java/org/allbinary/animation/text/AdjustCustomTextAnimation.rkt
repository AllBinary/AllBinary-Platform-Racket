#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.animation.text

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./CustomTextAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CustomTextAnimation.rkt"))

(define AdjustCustomTextAnimation%
  (class CustomTextAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.text.AdjustCustomTextAnimation")
    (field [f_dx 0])
    (field [f_dy 0])
    (define/override (jm_getDx_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dx this)))))
    (define/override (jm_setDx_1 _dx)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dx this _dx))))
    (define/override (jm_getDy_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dy this)))))
    (define/override (jm_setDy_1 _dy)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dy this _dy))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (super jm_paintXY_3 _graphics (JR.i32 (+ _x (JR.get-field f_dx this))) (JR.i32 (+ _y (JR.get-field f_dy this)))))))))
(define (AdjustCustomTextAnimation.jclassValue) AdjustCustomTextAnimation%)
(JR.registerType "AdjustCustomTextAnimation" AdjustCustomTextAnimation%)

(JR.registerClass! AdjustCustomTextAnimation% CustomTextAnimation% #f)

(define (AdjustCustomTextAnimation.jinit_5 this _text _fontSize _dx _dy _animationBehavior)
  (CustomTextAnimation.jinit_3 this _text _fontSize _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_dx this _dx)
        (JR.set-field! f_dy this _dy))))
(define (AdjustCustomTextAnimation.jnew_5 _text _fontSize _dx _dy _animationBehavior)
  (JR.clinitChain CustomTextAnimation%)
  (define this (new AdjustCustomTextAnimation% [jclass "AdjustCustomTextAnimation"]))
  (AdjustCustomTextAnimation.jinit_5 this _text _fontSize _dx _dy _animationBehavior)
  this)



