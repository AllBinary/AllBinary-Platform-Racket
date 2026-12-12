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
  "../../../../org/allbinary/animation/Animation.rkt")
(lazy-require ["../../../../org/allbinary/game/graphics/hud/BasicHudFactory.rkt" (BasicHudFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/Animation.rkt"))

(define HealthBarAnimation%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.health.HealthBarAnimation")
    (field [f_basicColorFactory JR.null])
    (field [f_x2 0])
    (field [f_thickness 0])
    (field [f_location 0])
    (field [f_allbinaryLayer JR.null])
    (define/public (jm_onHealthChange_1 _newX2)
    (let ([_quarter JR.null])
      (let/ec jreturn
        (JR.set-field! f_x2 this _newX2)
        (set! _quarter (arithmetic-shift (JR.send (JR.get-field f_allbinaryLayer this) jm_getWidth_0) (- (bitwise-and 2 31))))
        (if (> (JR.get-field f_x2 this) (JR.i32 (* _quarter 3)))
            (begin
            (JR.set-field! f_basicColor this (JR.get-field f_GREEN (JR.get-field f_basicColorFactory this)))
            (JR.set-field! f_colorP this (JR.valueCall (JR.get-field f_basicColor this) 'jm_intValue_0)))
            (if (> (JR.get-field f_x2 this) (JR.i32 (* _quarter 2)))
            (begin
            (JR.set-field! f_basicColor this (JR.get-field f_YELLOW (JR.get-field f_basicColorFactory this)))
            (JR.set-field! f_colorP this (JR.valueCall (JR.get-field f_basicColor this) 'jm_intValue_0)))
            (if (> (JR.get-field f_x2 this) _quarter)
            (begin
            (JR.set-field! f_basicColor this (JR.get-field f_ORANGE (JR.get-field f_basicColorFactory this)))
            (JR.set-field! f_colorP this (JR.valueCall (JR.get-field f_basicColor this) 'jm_intValue_0)))
            (begin
            (JR.set-field! f_basicColor this (JR.get-field f_RED (JR.get-field f_basicColorFactory this)))
            (JR.set-field! f_colorP this (JR.valueCall (JR.get-field f_basicColor this) 'jm_intValue_0)))))))))
    (define/public (jm_getY_0)
    (let ([_basicHudFactory JR.null])
      (let/ec jreturn
        (set! _basicHudFactory (BasicHudFactory.jm_getInstance_0))
        (if (= (JR.get-field f_location this) (JR.get-field f_TOPLEFT _basicHudFactory))
            (begin
            (jreturn (JR.i32 (- (JR.send (JR.send (JR.get-field f_allbinaryLayer this) jm_getViewPosition_0) jm_getY_0) 4))))
            (when (= (JR.get-field f_location this) (JR.get-field f_BOTTOMLEFT _basicHudFactory))
            (begin
            (jreturn (JR.i32 (+ (JR.send (JR.send (JR.get-field f_allbinaryLayer this) jm_getViewPosition_0) jm_getY2_0) 4))))))
        (jreturn (JR.i32 (- 1))))))))
(define (HealthBarAnimation.jclassValue) HealthBarAnimation%)
(JR.registerType "HealthBarAnimation" HealthBarAnimation%)

(JR.registerClass! HealthBarAnimation% Animation% #f)

(define (HealthBarAnimation.jinit_2 this _layerInterface _location)
  (Animation.jinit_0 this)
    (JR.set-field! f_basicColorFactory this (BasicColorFactory.jm_getInstance_0))
    
    
    
    
    (let ([_basicHudFactory JR.null])
      (let/ec jreturn
        (JR.set-field! f_allbinaryLayer this _layerInterface)
        (JR.set-field! f_location this _location)
        (set! _basicHudFactory (BasicHudFactory.jm_getInstance_0))
        (when (and (not (= (JR.get-field f_location this) (JR.get-field f_TOPLEFT _basicHudFactory))) (not (= (JR.get-field f_location this) (JR.get-field f_BOTTOMLEFT _basicHudFactory))))
            (begin
            (raise (JR.newException "Exception" "Location Not Valid"))))
        (if (> (JR.send _layerInterface jm_getWidth_0) 40)
            (begin
            (JR.set-field! f_thickness this 3))
            (if (> (JR.send _layerInterface jm_getWidth_0) 20)
            (begin
            (JR.set-field! f_thickness this 2))
            (begin
            (JR.set-field! f_thickness this 1)))))))
(define (HealthBarAnimation.jnew_2 _layerInterface _location)
  (JR.clinitChain Animation%)
  (define this (new HealthBarAnimation% [jclass "HealthBarAnimation"]))
  (HealthBarAnimation.jinit_2 this _layerInterface _location)
  this)



