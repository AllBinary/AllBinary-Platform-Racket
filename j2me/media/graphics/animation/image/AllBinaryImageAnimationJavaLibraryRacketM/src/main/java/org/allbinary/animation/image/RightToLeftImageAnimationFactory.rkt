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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BaseImageAnimationFactory.rkt")
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["./RightToLeftImageAnimation.rkt" (RightToLeftImageAnimation.jnew_2)])
(lazy-require ["./AdjustedRightToLeftImageAnimation.rkt" (AdjustedRightToLeftImageAnimation.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define RightToLeftImageAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.RightToLeftImageAnimationFactory")
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_scaledImage JR.null])
      (let/ec jreturn
        (set! _scaledImage (send (get-field f_animationFactoryImageScaleUtil this) jm_createImage_5 (send this jm_getImage_0) (get-field f_width (get-field f_animationFactoryInitializationVisitor this)) (get-field f_height (get-field f_animationFactoryInitializationVisitor this)) (get-field f_scaleWidth (get-field f_scaleProperties this)) (get-field f_scaleHeight (get-field f_scaleProperties this))))
        (if (or (not (= (get-field f_dx (get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (get-field f_dy (get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (send (get-field f_animationFactoryImageScaleUtil this) jm_processAdjust_1 this)
            (jreturn (AdjustedRightToLeftImageAnimation.jnew_4 _scaledImage (get-field f_dx (get-field f_animationFactoryInitializationVisitor this)) (get-field f_dy (get-field f_animationFactoryInitializationVisitor this)) (send (get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (RightToLeftImageAnimation.jnew_2 _scaledImage (send (get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))))
(define (RightToLeftImageAnimationFactory.jclassValue) RightToLeftImageAnimationFactory%)
(JR.registerType "RightToLeftImageAnimationFactory" RightToLeftImageAnimationFactory%)

(JR.registerClass! RightToLeftImageAnimationFactory% BaseImageAnimationFactory% #f)

(define (RightToLeftImageAnimationFactory.jinit_4 this _image _dx _dy _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) (send _image jm_getWidth_0) (send _image jm_getHeight_0) _dx _dy _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (RightToLeftImageAnimationFactory.jnew_4 _image _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new RightToLeftImageAnimationFactory% [jclass "RightToLeftImageAnimationFactory"]))
  (RightToLeftImageAnimationFactory.jinit_4 this _image _dx _dy _animationBehaviorFactory)
  this)



