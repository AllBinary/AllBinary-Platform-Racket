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
(lazy-require ["./LeftToRightImageAnimation.rkt" (LeftToRightImageAnimation.jnew_3)])
(lazy-require ["./AdjustedLeftToRightImageAnimation.rkt" (AdjustedLeftToRightImageAnimation.jnew_5)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define LeftToRightImageAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.LeftToRightImageAnimationFactory")
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_scaledImage JR.null])
      (let/ec jreturn
        (set! _scaledImage (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_createImage_5 (JR.send this jm_getImage_0) (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_processAdjust_1 this)
            (jreturn (AdjustedLeftToRightImageAnimation.jnew_5 _scaledImage (JR.send this jm_getSequenceArray_0) (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (LeftToRightImageAnimation.jnew_3 _scaledImage (JR.send this jm_getSequenceArray_0) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))))
(define (LeftToRightImageAnimationFactory.jclassValue) LeftToRightImageAnimationFactory%)
(JR.registerType "LeftToRightImageAnimationFactory" LeftToRightImageAnimationFactory%)

(JR.registerClass! LeftToRightImageAnimationFactory% BaseImageAnimationFactory% #f)

(define (LeftToRightImageAnimationFactory.jinit_5 this _image _sequenceArray _dx _dy _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image _sequenceArray (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0) _dx _dy _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (LeftToRightImageAnimationFactory.jnew_5 _image _sequenceArray _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new LeftToRightImageAnimationFactory% [jclass "LeftToRightImageAnimationFactory"]))
  (LeftToRightImageAnimationFactory.jinit_5 this _image _sequenceArray _dx _dy _animationBehaviorFactory)
  this)



