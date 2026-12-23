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
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE_ARRAY)])
(lazy-require ["../../../../org/allbinary/animation/VectorAnimation.rkt" (VectorAnimation.jm_createVectorAnimation_3)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameConfigurationCentral.rkt" (GameConfigurationCentral.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/AnimationFrameToImageUtil.rkt" (AnimationFrameToImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/media/image/ImageToRotationImageArrayUtil.rkt" (ImageToRotationImageArrayUtil.jm_getInstance_0)])
(lazy-require ["./AdjustedImageArrayRotationAnimation.rkt" (AdjustedImageArrayRotationAnimation.jnew_6 AdjustedImageArrayRotationAnimation.jm_createAnimation_4)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define VectorToImageArrayRotationAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.VectorToImageArrayRotationAnimationFactory")
    (field [f_imageArray JR.null])
    (field [f_angleIncrement 0])
    (define/public (jm_init_0)
    (let ([_angleFactory JR.null])
      (let/ec jreturn
        (set! _angleFactory (AngleFactory.jm_getInstance_0))
        (JR.set-field! f_angleIncrement this (JR.idiv (JR.get-field f_TOTAL_ANGLE _angleFactory) (JR.send (GameConfigurationCentral.jm_getInstance_0) jm_getGameControlFidelity_0)))
        (JR.set-field! f_imageArray this (JR.send (ImageToRotationImageArrayUtil.jm_getInstance_0) jm_generate_3 (JR.send this jm_getImage_0) (JR.send this jm_getAngleIncrement_0) (JR.castIntegral 'INT (JR.get-field f_TOTAL_ANGLE _angleFactory)))))))
    (define/override (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (jreturn (AdjustedImageArrayRotationAnimation.jnew_6 (JR.get-field f_imageArray this) (AngleInfo.jm_getInstance_1 (JR.castIntegral 'SHORT (JR.send this jm_getAngleIncrement_0))) (JR.castIntegral 'INT (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0))) (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (AdjustedImageArrayRotationAnimation.jm_createAnimation_4 (JR.get-field f_imageArray this) (AngleInfo.jm_getInstance_1 (JR.castIntegral 'SHORT (JR.get-field f_angleIncrement this))) (JR.castIntegral 'INT (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0))) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
    (define/public (jm_getAngleIncrement_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleIncrement this)))))
    (define/override (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (VectorToImageArrayRotationAnimationFactory.jclassValue) VectorToImageArrayRotationAnimationFactory%)
(JR.registerType "VectorToImageArrayRotationAnimationFactory" VectorToImageArrayRotationAnimationFactory%)

(JR.registerClass! VectorToImageArrayRotationAnimationFactory% BaseImageAnimationFactory% #f)

(define (VectorToImageArrayRotationAnimationFactory.jinit_3 this _vectorInfo _basicColor _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this (JR.send (AnimationFrameToImageUtil.jm_getInstance_0) jm_getInstanceTranslate_3 (JR.send _vectorInfo jm_getWidth_0) (JR.send _vectorInfo jm_getHeight_0) (VectorAnimation.jm_createVectorAnimation_3 (JR.send _vectorInfo jm_getPoints_0) _basicColor (JR.send _animationBehaviorFactory jm_getOrCreateInstance_0))) (PrimitiveIntUtil.jm_getArrayInstance_0) 0 0 0 0 _animationBehaviorFactory)
    (set-field! f_imageArray this (NullImage.jstatic_NULL_IMAGE_ARRAY))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_0))))
(define (VectorToImageArrayRotationAnimationFactory.jnew_3 _vectorInfo _basicColor _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new VectorToImageArrayRotationAnimationFactory% [jclass "VectorToImageArrayRotationAnimationFactory"]))
  (VectorToImageArrayRotationAnimationFactory.jinit_3 this _vectorInfo _basicColor _animationBehaviorFactory)
  this)



