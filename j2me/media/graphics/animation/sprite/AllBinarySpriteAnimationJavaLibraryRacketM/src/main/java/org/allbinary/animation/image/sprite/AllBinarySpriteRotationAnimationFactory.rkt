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
  "../../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.rkt"
  "../../../../../org/allbinary/animation/image/BaseImageAnimationFactory.rkt")
(lazy-require ["../../../../../org/allbinary/animation/AnimationBehaviorFactory.rkt" (AnimationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/image/sprite/AnimationFactorySpriteScaleUtil.rkt" (AnimationFactorySpriteScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["./AllBinarySpriteRotationAnimation.rkt" (AllBinarySpriteRotationAnimation.jnew_3)])
(lazy-require ["./AllBinaryAdjustedSpriteRotationAnimation.rkt" (AllBinaryAdjustedSpriteRotationAnimation.jnew_5)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/animation/image/BaseImageAnimationFactory.rkt"))
(provide (all-from-out "../../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.rkt"))

(define AllBinarySpriteRotationAnimationFactory%
  (class BaseImageAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.sprite.AllBinarySpriteRotationAnimationFactory")
    (field [f_animationFactorySpriteScaleUtil JR.null])
    (define/public (jm_init_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor this) _dx)
        (JR.set-field! f_dy (JR.get-field f_animationFactoryInitializationVisitor this) _dy))))
    (define/public (jm_initWH_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 _dx _dy)
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor this) (JR.i32 (+ (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.idiv (JR.i32 (- (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)))) 5))))
        (JR.set-field! f_dy (JR.get-field f_animationFactoryInitializationVisitor this) (JR.i32 (+ (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.idiv (JR.i32 (- (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)))) 5)))))))
    (define/override (jm_getInstance_1 _instanceId)
    (let ([_sprite JR.null])
      (let/ec jreturn
        (set! _sprite (JR.send (JR.get-field f_animationFactorySpriteScaleUtil this) jm_createImage_5 (JR.send this jm_getImage_0) (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this))))
        (if (or (not (= (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) 0)) (not (= (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) 0)))
            (begin
            (jreturn (AllBinaryAdjustedSpriteRotationAnimation.jnew_5 _sprite (JR.send this jm_getImage_0) (JR.get-field f_dx (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.get-field f_dy (JR.get-field f_animationFactoryInitializationVisitor this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))
            (begin
            (jreturn (AllBinarySpriteRotationAnimation.jnew_3 _sprite (JR.send this jm_getImage_0) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getInstance_1 0)))))))
(define (AllBinarySpriteRotationAnimationFactory.jclassValue) AllBinarySpriteRotationAnimationFactory%)
(JR.registerType "AllBinarySpriteRotationAnimationFactory" AllBinarySpriteRotationAnimationFactory%)

(JR.registerClass! AllBinarySpriteRotationAnimationFactory% BaseImageAnimationFactory% #f)

(define (AllBinarySpriteRotationAnimationFactory.jinit_7 this _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
  (BaseImageAnimationFactory.jinit_7 this _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
    (JR.set-field! f_animationFactorySpriteScaleUtil this (AnimationFactorySpriteScaleUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (eq? _animationBehaviorFactory (AnimationBehaviorFactory.jm_getInstance_0))
            (begin
            (ForcedLogUtil.jm_log_2 "Using default AnimationBehaviorFactory with IndexedAnimationFactory" this))))))
(define (AllBinarySpriteRotationAnimationFactory.jnew_7 _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
  (define this (new AllBinarySpriteRotationAnimationFactory% [jclass "AllBinarySpriteRotationAnimationFactory"]))
  (AllBinarySpriteRotationAnimationFactory.jinit_7 this _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
  this)

(define (AllBinarySpriteRotationAnimationFactory.jm_createWHDY_4 _image _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_spriteRotationAnimationFactory JR.null])
      (let/ec jreturn
        (set! _spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) (arithmetic-shift (JR.send _image jm_getHeight_0) (- (bitwise-and 2 31))) (arithmetic-shift (JR.send _image jm_getHeight_0) (- (bitwise-and 2 31))) 0 0 _animationBehaviorFactory))
        (JR.send _spriteRotationAnimationFactory jm_initWH_2 _dx _dy)
        (jreturn _spriteRotationAnimationFactory))))

(define (AllBinarySpriteRotationAnimationFactory.jm_createWH_2 _image _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinarySpriteRotationAnimationFactory.jm_createWHDY_4 _image 0 0 _animationBehaviorFactory)))))

(define (AllBinarySpriteRotationAnimationFactory.jm_createDXY_4 _image _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_spriteRotationAnimationFactory JR.null])
      (let/ec jreturn
        (set! _spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) (JR.send _image jm_getHeight_0) (JR.send _image jm_getHeight_0) 0 0 _animationBehaviorFactory))
        (JR.send _spriteRotationAnimationFactory jm_init_2 _dx _dy)
        (jreturn _spriteRotationAnimationFactory))))

(define (AllBinarySpriteRotationAnimationFactory.jm_createDXYQ_4 _image _dx _dy _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ([_spriteRotationAnimationFactory JR.null])
      (let/ec jreturn
        (set! _spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) (arithmetic-shift (JR.send _image jm_getHeight_0) (- (bitwise-and 2 31))) (arithmetic-shift (JR.send _image jm_getHeight_0) (- (bitwise-and 2 31))) 0 0 _animationBehaviorFactory))
        (JR.send _spriteRotationAnimationFactory jm_init_2 _dx _dy)
        (jreturn _spriteRotationAnimationFactory))))

(define (AllBinarySpriteRotationAnimationFactory.jm_createQ_2 _image _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinarySpriteRotationAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) (arithmetic-shift (JR.send _image jm_getHeight_0) (- (bitwise-and 2 31))) (arithmetic-shift (JR.send _image jm_getHeight_0) (- (bitwise-and 2 31))) 0 0 _animationBehaviorFactory)))))

(define (AllBinarySpriteRotationAnimationFactory.jm_createWHF_2 _image _animationBehaviorFactory)
  (JR.clinitChain BaseImageAnimationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinarySpriteRotationAnimationFactory.jnew_7 _image (PrimitiveIntUtil.jm_getArrayInstance_0) (JR.send _image jm_getHeight_0) (JR.send _image jm_getHeight_0) 0 0 _animationBehaviorFactory)))))



