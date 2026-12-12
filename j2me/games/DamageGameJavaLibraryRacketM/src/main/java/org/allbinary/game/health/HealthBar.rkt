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
;; package org.allbinary.game.health

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/paint/Paintable.rkt"
  "./HealthListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/Paintable.rkt"))
(provide (all-from-out "./HealthListenerInterface.rkt"))

(define HealthBar%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.health.HealthBar")
    (field [f_animationInterface JR.null])
    (field [f_healthInterface JR.null])
    (field [f_allbinaryLayer JR.null])
    (define/public (jm_onHealthChange_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_onHealthChange_1 (JR.idiv (JR.i32 (* (JR.send (JR.get-field f_healthInterface this) jm_getHealth_0) (JR.send (JR.get-field f_allbinaryLayer this) jm_getWidth_0))) (JR.send (JR.get-field f_healthInterface this) jm_getMaxHealth_0))))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics 0 0))))
    (define/override (jm_paintThreed_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintThreedXYZ_4 _graphics 0 0 0))))))
(define (HealthBar.jclassValue) HealthBar%)
(JR.registerType "HealthBar" HealthBar%)

(JR.registerClass! HealthBar% Paintable% #f)

(define (HealthBar.jinit_4 this _layerInterface _healthInterface _animationInterface _direction)
  (Paintable.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allbinaryLayer this _layerInterface)
        (JR.set-field! f_animationInterface this _animationInterface)
        (JR.set-field! f_healthInterface this _healthInterface)
        (JR.send (JR.get-field f_healthInterface this) jm_addListener_1 this)
        (JR.send this jm_onHealthChange_0))))
(define (HealthBar.jnew_4 _layerInterface _healthInterface _animationInterface _direction)
  (JR.clinitChain Paintable%)
  (define this (new HealthBar% [jclass "HealthBar"]))
  (HealthBar.jinit_4 this _layerInterface _healthInterface _animationInterface _direction)
  this)



