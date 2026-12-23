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
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLUtil.rkt" (OpenGLUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["./AllBinaryJ2SEImageRotationAnimation.rkt" (AllBinaryJ2SEImageRotationAnimation.jnew_5)])
(lazy-require ["./AllBinaryAdjustedJ2SEImageRotationAnimation.rkt" (AllBinaryAdjustedJ2SEImageRotationAnimation.jnew_7)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define AllBinaryJ2SEImageRotationAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory")
    (field [f_angleIncrementP 0])
    (field [f_resizeCanvasForRotation #f])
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
    (let ([_imageCopyUtil JR.null][_canvasImage JR.null][_scaledImage JR.null][_openGLUtil JR.null][_copyOfScaledImage JR.null])
      (let/ec jreturn
        (set! _imageCopyUtil (ImageCopyUtil.jm_getInstance_0))
        (set! _canvasImage (JR.send this jm_getCanvasImage_0))
        (set! _scaledImage (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_createImage_5 _canvasImage (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (set! _openGLUtil (OpenGLUtil.jm_getInstance_0))
        (set! _scaledImage (JR.send _openGLUtil jm_addImage_1 _scaledImage))
        (set! _copyOfScaledImage (JR.send _imageCopyUtil jm_createImageForRotation_1 _scaledImage))
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_processAdjust_1 this)
            (jreturn (AllBinaryAdjustedJ2SEImageRotationAnimation.jnew_7 _scaledImage _copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrementP this)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (AllBinaryJ2SEImageRotationAnimation.jnew_5 _scaledImage _copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrementP this)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
    (define/public (jm_getAngleIncrement_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleIncrementP this)))))))
(define (AllBinaryJ2SEImageRotationAnimationFactory.jclassValue) AllBinaryJ2SEImageRotationAnimationFactory%)
(JR.registerType "AllBinaryJ2SEImageRotationAnimationFactory" AllBinaryJ2SEImageRotationAnimationFactory%)

(JR.registerClass! AllBinaryJ2SEImageRotationAnimationFactory% BaseImageAnimationFactory% #f)

(define (AllBinaryJ2SEImageRotationAnimationFactory.jinit_6 this _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  (BaseImageAnimationFactory.jinit_7 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) _width _height 0 0 _animationBehaviorFactory)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_angleIncrementP this _angleIncrement)
        (JR.set-field! f_resizeCanvasForRotation this _resizeCanvasForRotation))))
(define (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new AllBinaryJ2SEImageRotationAnimationFactory% [jclass "AllBinaryJ2SEImageRotationAnimationFactory"]))
  (AllBinaryJ2SEImageRotationAnimationFactory.jinit_6 this _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  this)

(define (AllBinaryJ2SEImageRotationAnimationFactory.jm_createDXY_8 _image _width _height _dx _dy _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_imageRotationAnimationFactory JR.null])
      (let/ec jreturn
        (set! _imageRotationAnimationFactory (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation))
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor _imageRotationAnimationFactory) _dx)
        (JR.set-field! f_dy (JR.get-field f_animationFactoryInitializationVisitor _imageRotationAnimationFactory) _dy)
        (JR.set-field! f_originalDx (JR.get-field f_animationFactoryInitializationVisitor _imageRotationAnimationFactory) _dx)
        (JR.set-field! f_originalDy (JR.get-field f_animationFactoryInitializationVisitor _imageRotationAnimationFactory) _dy)
        (jreturn _imageRotationAnimationFactory))))



