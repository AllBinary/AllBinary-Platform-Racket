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
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../org/allbinary/image/GameFeatureImageCacheFactory.rkt" (GameFeatureImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/ScreenRelationalUtil.rkt" (ScreenRelationalUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageScaleUtil.rkt" (ImageScaleUtil.jm_getInstance_0)])
(lazy-require ["./ImageAnimation.rkt" (ImageAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageAnimationFactory.rkt"))

(define AllBinaryScreenRelationalImageAnimationInterfaceFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryScreenRelationalImageAnimationInterfaceFactory")
    (field [f_lastImage JR.null])
    (define/override (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn (ImageAnimation.jnew_2 (JR.get-field f_lastImage this) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
(define (AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclassValue) AllBinaryScreenRelationalImageAnimationInterfaceFactory%)
(JR.registerType "AllBinaryScreenRelationalImageAnimationInterfaceFactory" AllBinaryScreenRelationalImageAnimationInterfaceFactory%)

(JR.registerClass! AllBinaryScreenRelationalImageAnimationInterfaceFactory% BaseImageAnimationFactory% #f)

(define (AllBinaryScreenRelationalImageAnimationInterfaceFactory.jinit_2 this _image _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) 0 0 0 0 _animationBehaviorFactory)
    (set-field! f_lastImage this (NullImage.jstatic_NULL_IMAGE))
    (let ([_androidImageInterface JR.null][_scale JR.null])
      (let/ec jreturn
        (void)
        (when (not (eq? (JR.get-field f_lastImage this) (NullImage.jstatic_NULL_IMAGE)))
            (begin
            (set! _androidImageInterface (JR.get-field f_lastImage this))
            (JR.send (JR.send _androidImageInterface jm_getBitmap_0) jm_recycle_0)))
        (set! _scale (JR.send (ScreenRelationalUtil.jm_getInstance_0) jm_getScaleImage_1 _image))
        (JR.set-field! f_lastImage this (JR.send (ImageScaleUtil.jm_getInstance_0) jm_createImage_5 (GameFeatureImageCacheFactory.jm_getInstance_0) (JR.send this jm_getImage_0) _scale _scale #f)))))
(define (AllBinaryScreenRelationalImageAnimationInterfaceFactory.jnew_2 _image _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new AllBinaryScreenRelationalImageAnimationInterfaceFactory% [jclass "AllBinaryScreenRelationalImageAnimationInterfaceFactory"]))
  (AllBinaryScreenRelationalImageAnimationInterfaceFactory.jinit_2 this _image _animationBehaviorFactory)
  this)



