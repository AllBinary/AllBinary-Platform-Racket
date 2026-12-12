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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BaseImageAnimationFactory.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehaviorFactory.rkt" (AnimationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLUtil.rkt" (OpenGLUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["./ImageAnimation.rkt" (ImageAnimation.jnew_2)])
(lazy-require ["./AdjustedImageAnimation.rkt" (AdjustedImageAnimation.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define ImageAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ImageAnimationFactory")
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_scaledImage JR.null][_openGLUtil JR.null])
      (let/ec jreturn
        (set! _scaledImage (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_createImage_5 (JR.send this jm_getImage_0) (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (set! _openGLUtil (OpenGLUtil.jm_getInstance_0))
        (set! _scaledImage (JR.send _openGLUtil jm_addImage_1 _scaledImage))
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_processAdjust_1 this)
            (jreturn (AdjustedImageAnimation.jnew_4 _scaledImage (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (ImageAnimation.jnew_2 _scaledImage (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))))
(define (ImageAnimationFactory.jclassValue) ImageAnimationFactory%)
(JR.registerType "ImageAnimationFactory" ImageAnimationFactory%)

(JR.registerClass! ImageAnimationFactory% BaseImageAnimationFactory% #f)

(define (ImageAnimationFactory.jinit_6 this _image _width _height _dx _dy _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) _width _height _dx _dy _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (ImageAnimationFactory.jnew_6 _image _width _height _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new ImageAnimationFactory% [jclass "ImageAnimationFactory"]))
  (ImageAnimationFactory.jinit_6 this _image _width _height _dx _dy _animationBehaviorFactory)
  this)

(define (ImageAnimationFactory.jm_createFactory_1 _image)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (ImageAnimationFactory.jnew_6 _image (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0) 0 0 (AnimationBehaviorFactory.jm_getInstance_0))))))



