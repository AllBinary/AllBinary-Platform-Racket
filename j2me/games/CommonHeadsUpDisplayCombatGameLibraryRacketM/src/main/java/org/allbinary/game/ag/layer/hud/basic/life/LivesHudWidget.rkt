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
;; package org.allbinary.game.ag.layer.hud.basic.life

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"
  "../../../../../../../../org/allbinary/graphics/paint/PaintableInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/graphics/paint/PaintableInterface.rkt"))

(define LivesHudWidget%
  (class BasicHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.life.LivesHudWidget")
    (field [f_lifeInterface JR.null])
    (field [f_xArray JR.null])
    (field [f_animationInterface JR.null])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_maxLives JR.null][_index JR.null])
      (let/ec jreturn
        (super jm_updateMeasurement_1 _graphics)
        (set! _maxLives (JR.castIntegral 'INT (JR.send (JR.send this jm_getLifeInterface_0) jm_getMaxlives_0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _maxLives)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_xArray this) _index (JR.i32 (+ (JR.send this jm_getX_0) (JR.i32 (* _index 16))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_onDisplayChangeEvent_1 _displayChangeEvent)
    (let ()
      (let/ec jreturn
        (super jm_onDisplayChangeEvent_1 _displayChangeEvent)
        (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this)))))
    (define/override (jm_setX_1 _x)
    (let ()
      (let/ec jreturn
        (super jm_setX_1 _x)
        (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this)))))
    (define/public (jm_paint_1 _graphics)
    (let ([_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (begin
            (set! _index (JR.castIntegral 'INT (JR.send (JR.send this jm_getLifeInterface_0) jm_get_0)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics (vector-ref (JR.get-field f_xArray this) _index) (JR.send this jm_getY_0))) (jloop))))))))
    (define/public (jm_paintThreed_1 _graphics)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getLifeInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lifeInterface this)))))))
(define (LivesHudWidget.jclassValue) LivesHudWidget%)
(JR.registerType "LivesHudWidget" LivesHudWidget%)

(JR.registerClass! LivesHudWidget% BasicHud% #f)

(define (LivesHudWidget.jinit_4 this _animationInterface _lifeInterface _location _direction)
  (BasicHud.jinit_4 this _location _direction 2 (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)))
    
    
    
    (let ([_size JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_lifeInterface this _lifeInterface)
        (set! _size (JR.castIntegral 'INT (JR.send (JR.send this jm_getLifeInterface_0) jm_getMaxlives_0)))
        (JR.set-field! f_xArray this (JR.newTypedArray #\I 0 _size))
        (JR.set-field! f_animationInterface this _animationInterface)
        (JR.set-field! f_updateMaxWidth this (JR.i32 (* (JR.send (JR.get-field f_lifeInterface this) jm_getMaxlives_0) 16)))
        (JR.set-field! f_updateMaxHeight this 16))))
(define (LivesHudWidget.jnew_4 _animationInterface _lifeInterface _location _direction)
  (JR.clinitChain BasicHud%)
  (define this (new LivesHudWidget% [jclass "LivesHudWidget"]))
  (LivesHudWidget.jinit_4 this _animationInterface _lifeInterface _location _direction)
  this)



