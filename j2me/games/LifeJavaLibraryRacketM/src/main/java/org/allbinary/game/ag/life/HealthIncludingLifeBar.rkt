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
;; package org.allbinary.game.ag.life

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/health/HealthListenerInterface.rkt"
  "../../../../../org/allbinary/graphics/paint/Paintable.rkt")
(lazy-require ["../../../../../org/allbinary/game/health/HealthBarTwodAnimation.rkt" (HealthBarTwodAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/paint/Paintable.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/health/HealthListenerInterface.rkt"))

(define HealthIncludingLifeBar%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.life.HealthIncludingLifeBar")
    (field [f_animationInterface JR.null])
    (field [f_life JR.null])
    (field [f_healthInterface JR.null])
    (field [f_allbinaryLayer JR.null])
    (define/public (jm_onHealthChange_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_onHealthChange_1 (JR.idiv (JR.i32 (* (JR.i32 (+ (JR.send (JR.get-field f_healthInterface this) jm_getHealth_0) (JR.i32 (* (JR.send (JR.get-field f_healthInterface this) jm_getMaxHealth_0) (JR.send (JR.get-field f_life this) jm_get_0))))) (JR.send (JR.get-field f_allbinaryLayer this) jm_getWidth_0))) (JR.i32 (+ (JR.send (JR.get-field f_healthInterface this) jm_getMaxHealth_0) (JR.i32 (* (JR.send (JR.get-field f_healthInterface this) jm_getMaxHealth_0) (JR.send (JR.get-field f_life this) jm_getStartLives_0))))))))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics 0 0))))
    (define/override (jm_paintThreed_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintThreedXYZ_4 _graphics 0 0 0))))))
(define (HealthIncludingLifeBar.jclassValue) HealthIncludingLifeBar%)
(JR.registerType "HealthIncludingLifeBar" HealthIncludingLifeBar%)

(JR.registerClass! HealthIncludingLifeBar% Paintable% #f)

(define (HealthIncludingLifeBar.jinit_5 this _layerInterface _life _healthInterface _animationInterface _direction)
  (Paintable.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allbinaryLayer this _layerInterface)
        (JR.set-field! f_animationInterface this _animationInterface)
        (JR.set-field! f_life this _life)
        (JR.set-field! f_healthInterface this _healthInterface)
        (JR.send (JR.get-field f_healthInterface this) jm_addListener_1 this)
        (JR.send this jm_onHealthChange_0))))
(define (HealthIncludingLifeBar.jnew_5 _layerInterface _life _healthInterface _animationInterface _direction)
  (JR.clinitChain Paintable%)
  (define this (new HealthIncludingLifeBar% [jclass "HealthIncludingLifeBar"]))
  (HealthIncludingLifeBar.jinit_5 this _layerInterface _life _healthInterface _animationInterface _direction)
  this)

(define (HealthIncludingLifeBar.jm_createHealthIncludingLifeBar_5 _layerInterface _life _healthInterface _location _direction)
  (JR.clinitChain Paintable%)
    (let ()
      (let/ec jreturn
        (jreturn (HealthIncludingLifeBar.jnew_5 _layerInterface _life _healthInterface (HealthBarTwodAnimation.jnew_2 _layerInterface _location) _direction)))))



