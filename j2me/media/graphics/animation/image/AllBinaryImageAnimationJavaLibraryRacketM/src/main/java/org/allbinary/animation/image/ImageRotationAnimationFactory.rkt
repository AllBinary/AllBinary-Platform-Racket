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
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["./ImageBaseRotationAnimation.rkt" (ImageBaseRotationAnimation.jnew_4)])
(lazy-require ["./AdjustedImageBaseRotationAnimation.rkt" (AdjustedImageBaseRotationAnimation.jnew_6)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define ImageRotationAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ImageRotationAnimationFactory")
    (field [f_angleIncrement 0])
    (define/override (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_processAdjust_1 this)
            (jreturn (AdjustedImageBaseRotationAnimation.jnew_6 (JR.send this jm_getImage_0) (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrement this)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (ImageBaseRotationAnimation.jnew_4 (JR.send this jm_getImage_0) (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrement this)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
    (define/public (jm_getAngleIncrementP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleIncrement this)))))))
(define (ImageRotationAnimationFactory.jclassValue) ImageRotationAnimationFactory%)
(JR.registerType "ImageRotationAnimationFactory" ImageRotationAnimationFactory%)

(JR.registerClass! ImageRotationAnimationFactory% BaseImageAnimationFactory% #f)

(define (ImageRotationAnimationFactory.jinit_7 this _image _width _height _dx _dy _angleIncrement _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) _width _height 0 0 _animationBehaviorFactory)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_angleIncrement this _angleIncrement)
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor this) _dx)
        (JR.set-field! f_dy (JR.get-field f_animationFactoryInitializationVisitor this) _dy))))
(define (ImageRotationAnimationFactory.jnew_7 _image _width _height _dx _dy _angleIncrement _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new ImageRotationAnimationFactory% [jclass "ImageRotationAnimationFactory"]))
  (ImageRotationAnimationFactory.jinit_7 this _image _width _height _dx _dy _angleIncrement _animationBehaviorFactory)
  this)



