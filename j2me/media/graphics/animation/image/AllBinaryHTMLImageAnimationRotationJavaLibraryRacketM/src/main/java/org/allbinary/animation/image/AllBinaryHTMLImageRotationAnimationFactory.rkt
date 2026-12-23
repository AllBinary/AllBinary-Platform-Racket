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
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["./AllBinaryHTMLImageRotationAnimation.rkt" (AllBinaryHTMLImageRotationAnimation.jnew_5)])
(lazy-require ["./AllBinaryAdjustedHTMLImageRotationAnimation.rkt" (AllBinaryAdjustedHTMLImageRotationAnimation.jnew_7)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define AllBinaryHTMLImageRotationAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimationFactory")
    (field [f_angleIncrement 0])
    (define/public (jm_init_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor this) _dx)
        (JR.set-field! f_dy (JR.get-field f_animationFactoryInitializationVisitor this) _dy)
        (JR.set-field! f_originalDx (JR.get-field f_animationFactoryInitializationVisitor this) _dx)
        (JR.set-field! f_originalDy (JR.get-field f_animationFactoryInitializationVisitor this) _dy))))
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_scaledImage JR.null][_copyOfScaledImage JR.null])
      (let/ec jreturn
        (set! _scaledImage (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_createImage_5 (JR.send this jm_getImage_0) (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (set! _copyOfScaledImage (JR.send (ImageCopyUtil.jm_getInstance_0) jm_createImage_1 _scaledImage))
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_processAdjust_1 this)
            (jreturn (AllBinaryAdjustedHTMLImageRotationAnimation.jnew_7 _scaledImage _copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.send this jm_getAngleIncrement_0)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (AllBinaryHTMLImageRotationAnimation.jnew_5 _scaledImage _copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrement this)) (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
    (define/public (jm_getAngleIncrement_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleIncrement this)))))))
(define (AllBinaryHTMLImageRotationAnimationFactory.jclassValue) AllBinaryHTMLImageRotationAnimationFactory%)
(JR.registerType "AllBinaryHTMLImageRotationAnimationFactory" AllBinaryHTMLImageRotationAnimationFactory%)

(JR.registerClass! AllBinaryHTMLImageRotationAnimationFactory% BaseImageAnimationFactory% #f)

(define (AllBinaryHTMLImageRotationAnimationFactory.jinit_5 this _image _width _height _angleIncrement _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) _width _height 0 0 _animationBehaviorFactory)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_angleIncrement this _angleIncrement))))
(define (AllBinaryHTMLImageRotationAnimationFactory.jnew_5 _image _width _height _angleIncrement _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new AllBinaryHTMLImageRotationAnimationFactory% [jclass "AllBinaryHTMLImageRotationAnimationFactory"]))
  (AllBinaryHTMLImageRotationAnimationFactory.jinit_5 this _image _width _height _angleIncrement _animationBehaviorFactory)
  this)

(define (AllBinaryHTMLImageRotationAnimationFactory.jm_createFactoryADXY_7 _image _width _height _dx _dy _angleIncrement _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_htmlImageRotationAnimationFactory JR.null])
      (let/ec jreturn
        (set! _htmlImageRotationAnimationFactory (AllBinaryHTMLImageRotationAnimationFactory.jnew_5 _image _width _height _angleIncrement _animationBehaviorFactory))
        (JR.send _htmlImageRotationAnimationFactory jm_init_2 _dx _dy)
        (jreturn _htmlImageRotationAnimationFactory))))



