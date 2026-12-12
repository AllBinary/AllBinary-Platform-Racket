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
;; package org.allbinary.animation.image.sprite

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/animation/image/BaseImageAnimationFactory.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/image/sprite/AnimationFactorySpriteScaleUtil.rkt" (AnimationFactorySpriteScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["./SpriteIndexedAnimation.rkt" (SpriteIndexedAnimation.jnew_4)])
(lazy-require ["./AdjustedSpriteIndexedAnimation.rkt" (AdjustedSpriteIndexedAnimation.jnew_6)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/animation/image/BaseImageAnimationFactory.rkt"))

(define OneRowSpriteIndexedAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory")
    (field [f_animationFactorySpriteScaleUtil JR.null])
    (define/public (jm_init_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor this) _dx)
        (JR.set-field! f_dy (JR.get-field f_animationFactoryInitializationVisitor this) _dy))))
    (define/public (jm_initW_1 _dx)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 _dx 0)
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor this) (JR.i32 (+ (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.i32 (- (arithmetic-shift (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (- (bitwise-and 2 31)))))))))))
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_sprite JR.null])
      (let/ec jreturn
        (set! _sprite (JR.send (JR.get-field f_animationFactorySpriteScaleUtil this) jm_createImage_5 (JR.send this jm_getImage_0) (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (jreturn (AdjustedSpriteIndexedAnimation.jnew_6 _sprite (JR.send this jm_getImage_0) (JR.get-field f_ZERO_ARRAY (BasicColorUtil.jm_getInstance_0)) (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (SpriteIndexedAnimation.jnew_4 _sprite (JR.send this jm_getImage_0) (JR.get-field f_ZERO_ARRAY (BasicColorUtil.jm_getInstance_0)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))))
(define (OneRowSpriteIndexedAnimationFactory.jclassValue) OneRowSpriteIndexedAnimationFactory%)
(JR.registerType "OneRowSpriteIndexedAnimationFactory" OneRowSpriteIndexedAnimationFactory%)

(JR.registerClass! OneRowSpriteIndexedAnimationFactory% BaseImageAnimationFactory% #f)

(define (OneRowSpriteIndexedAnimationFactory.jinit_7 this _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
    (JR.set-field! f_animationFactorySpriteScaleUtil this (AnimationFactorySpriteScaleUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (OneRowSpriteIndexedAnimationFactory.jnew_7 _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new OneRowSpriteIndexedAnimationFactory% [jclass "OneRowSpriteIndexedAnimationFactory"]))
  (OneRowSpriteIndexedAnimationFactory.jinit_7 this _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
  this)

(define (OneRowSpriteIndexedAnimationFactory.jm_createFactoryDX_3 _image _dx _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_oneRowSpriteIndexedAnimationFactory JR.null])
      (let/ec jreturn
        (set! _oneRowSpriteIndexedAnimationFactory (OneRowSpriteIndexedAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) (JR.send _image jm_getHeight_0) (JR.send _image jm_getHeight_0) 0 0 _animationBehaviorFactory))
        (JR.send _oneRowSpriteIndexedAnimationFactory jm_initW_1 _dx)
        (jreturn _oneRowSpriteIndexedAnimationFactory))))

(define (OneRowSpriteIndexedAnimationFactory.jm_createFactoryDXY_4 _image _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_oneRowSpriteIndexedAnimationFactory JR.null])
      (let/ec jreturn
        (set! _oneRowSpriteIndexedAnimationFactory (OneRowSpriteIndexedAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) (JR.send _image jm_getHeight_0) (JR.send _image jm_getHeight_0) 0 0 _animationBehaviorFactory))
        (JR.send _oneRowSpriteIndexedAnimationFactory jm_init_2 _dx _dy)
        (jreturn _oneRowSpriteIndexedAnimationFactory))))

(define (OneRowSpriteIndexedAnimationFactory.jm_createFactoryWH_4 _image _width _height _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (OneRowSpriteIndexedAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) _width _height 0 0 _animationBehaviorFactory)))))

(define (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _image _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (OneRowSpriteIndexedAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) (JR.send _image jm_getHeight_0) (JR.send _image jm_getHeight_0) 0 0 _animationBehaviorFactory)))))



