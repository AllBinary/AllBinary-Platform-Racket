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
(lazy-require ["./BottomToTopImageAnimation.rkt" (BottomToTopImageAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define BottomToTopImageAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.BottomToTopImageAnimationFactory")
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_scaledImage JR.null])
      (let/ec jreturn
        (set! _scaledImage (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_createImage_5 (JR.send this jm_getImage_0) (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (jreturn (BottomToTopImageAnimation.jnew_2 _scaledImage (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
(define (BottomToTopImageAnimationFactory.jclassValue) BottomToTopImageAnimationFactory%)
(JR.registerType "BottomToTopImageAnimationFactory" BottomToTopImageAnimationFactory%)

(JR.registerClass! BottomToTopImageAnimationFactory% BaseImageAnimationFactory% #f)

(define (BottomToTopImageAnimationFactory.jinit_2 this _image _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0) 0 0 _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (BottomToTopImageAnimationFactory.jnew_2 _image _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new BottomToTopImageAnimationFactory% [jclass "BottomToTopImageAnimationFactory"]))
  (BottomToTopImageAnimationFactory.jinit_2 this _image _animationBehaviorFactory)
  this)



