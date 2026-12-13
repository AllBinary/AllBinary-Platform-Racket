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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./ProceduralAnimationInterfaceFactoryInterface.rkt")
(lazy-require ["../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["./VectorExplosionGenerator.rkt" (VectorExplosionGenerator.jm_getInstance_0)])
(lazy-require ["./VectorRotationAnimation.rkt" (VectorRotationAnimation.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./ProceduralAnimationInterfaceFactoryInterface.rkt"))

(define VectorExplosionAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.VectorExplosionAnimationFactory")
    (field [f_vectorExplosionGenerator JR.null])
    (field [f_basicColor JR.null])
    (field [f_animationBehaviorFactory JR.null])
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
    (let ([_vectorRotationAnimationInterface JR.null][_frame JR.null][_framePoints JR.null][_points JR.null])
      (let/ec jreturn
        (set! _vectorRotationAnimationInterface _animationInterface)
        (set! _frame (JR.send _vectorRotationAnimationInterface jm_getFrame_0))
        (set! _framePoints (JR.send _vectorRotationAnimationInterface jm_getPoints_1 _frame))
        (set! _points (JR.send (JR.get-field f_vectorExplosionGenerator this) jm_getInstance_3 _framePoints 6 (JR.get-field f_ROTATION (JR.get-field f_vectorExplosionGenerator this))))
        (jreturn (VectorRotationAnimation.jnew_3 _points (JR.send this jm_getBasicColorP_0) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))
    (define/public (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicColor this _basicColor))))
    (define/public (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicColor this)))))))
(define (VectorExplosionAnimationFactory.jclassValue) VectorExplosionAnimationFactory%)
(JR.registerType "VectorExplosionAnimationFactory" VectorExplosionAnimationFactory%)

(define (VectorExplosionAnimationFactory.jinit_2 this _basicColor _animationBehaviorFactory)
    (set-field! f_vectorExplosionGenerator this (VectorExplosionGenerator.jm_getInstance_0))
    (set-field! f_basicColor this (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationBehaviorFactory this _animationBehaviorFactory)
        (JR.send this jm_setBasicColorP_1 _basicColor))))
(define (VectorExplosionAnimationFactory.jnew_2 _basicColor _animationBehaviorFactory)
  (define this (new VectorExplosionAnimationFactory% [jclass "VectorExplosionAnimationFactory"]))
  (VectorExplosionAnimationFactory.jinit_2 this _basicColor _animationBehaviorFactory)
  this)



