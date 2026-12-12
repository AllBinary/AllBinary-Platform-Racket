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
(lazy-require ["./TopToBottomImageAnimation.rkt" (TopToBottomImageAnimation.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define TopToBottomImageAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.TopToBottomImageAnimationFactory")
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_scaledImage JR.null])
      (let/ec jreturn
        (set! _scaledImage (JR.send (JR.get-field f_animationFactoryImageScaleUtil this) jm_createImage_5 (JR.send this jm_getImage_0) (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (jreturn (TopToBottomImageAnimation.jnew_3 _scaledImage (JR.send this jm_getSequenceArray_0) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
(define (TopToBottomImageAnimationFactory.jclassValue) TopToBottomImageAnimationFactory%)
(JR.registerType "TopToBottomImageAnimationFactory" TopToBottomImageAnimationFactory%)

(JR.registerClass! TopToBottomImageAnimationFactory% BaseImageAnimationFactory% #f)

(define (TopToBottomImageAnimationFactory.jinit_3 this _image _sequenceArray _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image _sequenceArray (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0) 0 0 _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (TopToBottomImageAnimationFactory.jnew_3 _image _sequenceArray _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new TopToBottomImageAnimationFactory% [jclass "TopToBottomImageAnimationFactory"]))
  (TopToBottomImageAnimationFactory.jinit_3 this _image _sequenceArray _animationBehaviorFactory)
  this)



