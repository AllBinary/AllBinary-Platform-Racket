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
  "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["./AllBinaryFlickerAndroidImageRotationAnimation.rkt" (AllBinaryFlickerAndroidImageRotationAnimation.jnew_5)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"))

(define AllBinaryFlickerAndroidImageRotationAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory")
    (field [f_image JR.null])
    (field [f_angleIncrement 0])
    (field [f_animationBehaviorFactory JR.null])
    (define/public (jm_getInstance_1 _instanceId)
    (let ([_image JR.null])
      (let/ec jreturn
        (set! _image (JR.send (ImageCopyUtil.jm_getInstance_0) jm_createImage_1 (JR.send this jm_getImage_0)))
        (jreturn (AllBinaryFlickerAndroidImageRotationAnimation.jnew_5 (JR.send this jm_getImage_0) _image (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrement this)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))
    (define/public (jm_getAngleIncrement_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleIncrement this)))))
    (define/public (jm_setImage_1 _image)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_image this _image))))
    (define/public (jm_getImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_image this)))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (AllBinaryFlickerAndroidImageRotationAnimationFactory.jclassValue) AllBinaryFlickerAndroidImageRotationAnimationFactory%)
(JR.registerType "AllBinaryFlickerAndroidImageRotationAnimationFactory" AllBinaryFlickerAndroidImageRotationAnimationFactory%)

(define (AllBinaryFlickerAndroidImageRotationAnimationFactory.jinit_5 this _image _width _height _angleIncrement _animationBehaviorFactory)
    (set-field! f_image this (NullImage.jstatic_NULL_IMAGE))
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setImage_1 _image)
        (JR.set-field! f_angleIncrement this _angleIncrement)
        (JR.set-field! f_animationBehaviorFactory this _animationBehaviorFactory))))
(define (AllBinaryFlickerAndroidImageRotationAnimationFactory.jnew_5 _image _width _height _angleIncrement _animationBehaviorFactory)
  (define this (new AllBinaryFlickerAndroidImageRotationAnimationFactory% [jclass "AllBinaryFlickerAndroidImageRotationAnimationFactory"]))
  (AllBinaryFlickerAndroidImageRotationAnimationFactory.jinit_5 this _image _width _height _angleIncrement _animationBehaviorFactory)
  this)



