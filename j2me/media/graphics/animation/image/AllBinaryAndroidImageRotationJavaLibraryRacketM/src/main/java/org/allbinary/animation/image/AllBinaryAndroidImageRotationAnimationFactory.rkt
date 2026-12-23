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
(lazy-require ["../../../../org/allbinary/game/configuration/GameConfigurationCentral.rkt" (GameConfigurationCentral.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["./AllBinaryFlickerAndroidImageRotationAnimation.rkt" (AllBinaryFlickerAndroidImageRotationAnimation.jnew_5)])
(lazy-require ["./AllBinaryAdjustedAndroidImageRotationAnimation.rkt" (AllBinaryAdjustedAndroidImageRotationAnimation.jnew_7)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define AllBinaryAndroidImageRotationAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory")
    (field [f_angleIncrement 0])
    (field [f_resizeCanvasForRotation #f])
    (define/public (jm_init_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor this) _dx)
        (JR.set-field! f_dy (JR.get-field f_animationFactoryInitializationVisitor this) _dy)
        (JR.set-field! f_originalDx (JR.get-field f_animationFactoryInitializationVisitor this) _dx)
        (JR.set-field! f_originalDy (JR.get-field f_animationFactoryInitializationVisitor this) _dy))))
    (define/public (jm_getCanvasImage_0)
    (let ([_features JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (and (JR.get-field f_resizeCanvasForRotation this) (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))))
            (begin
            (jreturn (JR.send (ImageCopyUtil.jm_getInstance_0) jm_createImageScale_3 (JR.send this jm_getImage_0) (JR.f32 1.44) #f)))
            (begin
            (jreturn (JR.send this jm_getImage_0)))))))
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_canvasImage JR.null][_scaledImage JR.null][_copyOfScaledImage JR.null])
      (let/ec jreturn
        (set! _canvasImage (JR.send this jm_getCanvasImage_0))
        (set! _scaledImage (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_createImage_5 _canvasImage (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (set! _copyOfScaledImage (JR.send (ImageCopyUtil.jm_getInstance_0) jm_createImage_1 _scaledImage))
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_processAdjust_1 this)
            (jreturn (AllBinaryAdjustedAndroidImageRotationAnimation.jnew_7 _scaledImage _copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrement this)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (AllBinaryFlickerAndroidImageRotationAnimation.jnew_5 _scaledImage _copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrement this)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))))
(define (AllBinaryAndroidImageRotationAnimationFactory.jclassValue) AllBinaryAndroidImageRotationAnimationFactory%)
(JR.registerType "AllBinaryAndroidImageRotationAnimationFactory" AllBinaryAndroidImageRotationAnimationFactory%)

(JR.registerClass! AllBinaryAndroidImageRotationAnimationFactory% BaseImageAnimationFactory% #f)

(define (AllBinaryAndroidImageRotationAnimationFactory.jinit_6 this _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  (BaseImageAnimationFactory.jinit_7 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) _width _height 0 0 _animationBehaviorFactory)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_angleIncrement this _angleIncrement)
        (JR.set-field! f_resizeCanvasForRotation this _resizeCanvasForRotation))))
(define (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new AllBinaryAndroidImageRotationAnimationFactory% [jclass "AllBinaryAndroidImageRotationAnimationFactory"]))
  (AllBinaryAndroidImageRotationAnimationFactory.jinit_6 this _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  this)

(define (AllBinaryAndroidImageRotationAnimationFactory.jm_createFactory_4 _image _width _height _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 _image _width _height (JR.castIntegral 'SHORT (JR.idiv (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send (GameConfigurationCentral.jm_getInstance_0) jm_getGameControlFidelity_0))) _animationBehaviorFactory #f)))))

(define (AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryA_5 _image _width _height _angleIncrement _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 _image _width _height _angleIncrement _animationBehaviorFactory #f)))))

(define (AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryU_2 _image _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_androidImageRotationAnimationFactory JR.null])
      (let/ec jreturn
        (set! _androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 _image (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0) (JR.castIntegral 'SHORT (JR.idiv (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send (GameConfigurationCentral.jm_getInstance_0) jm_getGameControlFidelity_0))) _animationBehaviorFactory #f))
        (JR.send _androidImageRotationAnimationFactory jm_init_2 (JR.i32 (- (arithmetic-shift (JR.send _image jm_getWidth_0) (- (bitwise-and 2 31))))) (JR.i32 (- (arithmetic-shift (JR.send _image jm_getHeight_0) (- (bitwise-and 2 31))))))
        (jreturn _androidImageRotationAnimationFactory))))

(define (AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryDXYU_4 _image _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_androidImageRotationAnimationFactory JR.null])
      (let/ec jreturn
        (set! _androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 _image (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0) (JR.castIntegral 'SHORT (JR.idiv (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send (GameConfigurationCentral.jm_getInstance_0) jm_getGameControlFidelity_0))) _animationBehaviorFactory #f))
        (JR.send _androidImageRotationAnimationFactory jm_init_2 _dx _dy)
        (jreturn _androidImageRotationAnimationFactory))))

(define (AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryADXY_8 _image _width _height _dx _dy _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_androidImageRotationAnimationFactory JR.null])
      (let/ec jreturn
        (set! _androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation))
        (JR.send _androidImageRotationAnimationFactory jm_init_2 _dx _dy)
        (jreturn _androidImageRotationAnimationFactory))))



