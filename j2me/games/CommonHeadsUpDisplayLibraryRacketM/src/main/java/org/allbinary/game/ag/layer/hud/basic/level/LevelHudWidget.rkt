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
;; package org.allbinary.game.ag.layer.hud.basic.level

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"
  "../../../../../../../../org/allbinary/graphics/paint/PaintableInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/math/PrimitiveLongUtil.rkt" (PrimitiveLongUtil.jm_createPowerOfTen_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/graphics/paint/PaintableInterface.rkt"))

(define LevelHudWidget%
  (class BasicHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.level.LevelHudWidget")
    (inherit/super jm_paintDX_8)
    (field [f_level 0])
    (field [f_maxlevel 0])
    (field [f_levelString JR.null])
    (field [f_levelNumberCharArray JR.null])
    (field [f_levelNumberTotalDigits 0])
    (field [f_offset 0])
    (field [f_primitiveLongUtil JR.null])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_updateMaxWidth this (JR.i32 (* (JR.send _font jm_getSize_0) 4)))
        (JR.set-field! f_offset this (JR.i32 (+ (JR.send _font jm_charsWidth_3 (JR.get-field f_levelString this) 0 (JR.length (JR.get-field f_levelString this))) (JR.send _font jm_getSize_0))))
        (super jm_updateMeasurement_1 _graphics))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_levelNumberCharArray this (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCharArray_1 (JR.get-field f_level this)))
        (JR.set-field! f_levelNumberTotalDigits this (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCurrentTotalDigits_0)))))
    (define/public (jm_setLevel_1 _level)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_level this _level)
        (JR.send this jm_update_0))))
    (define/public (jm_nextLevel_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_level this (JR.i32 (+ (JR.get-field f_level this) 1)))
        (JR.send this jm_update_0))))
    (define/public (jm_previousLevel_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_level this (JR.i32 (- (JR.get-field f_level this) 1)))
        (when (< (JR.get-field f_level this) 0)
            (begin
            (JR.set-field! f_level this 0)))
        (JR.send this jm_update_0))))
    (define/public (jm_isComplete_0)
    (let ()
      (let/ec jreturn
        (if (<= (JR.get-field f_level this) (JR.get-field f_maxlevel this))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paintDX_8 _graphics (JR.get-field f_levelString this) 0 (JR.length (JR.get-field f_levelString this)) (JR.get-field f_levelNumberCharArray this) 0 (JR.get-field f_levelNumberTotalDigits this) (JR.get-field f_offset this)))))
    (define/public (jm_paintThreed_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (LevelHudWidget.jclassValue) LevelHudWidget%)
(JR.registerType "LevelHudWidget" LevelHudWidget%)

(JR.registerClass! LevelHudWidget% BasicHud% #f)

(define (LevelHudWidget.jinit_3 this _maxlevel _location _direction)
  (BasicHud.jinit_4 this _location _direction 2 (JR.get-field f_GREY (BasicColorFactory.jm_getInstance_0)))
    
    
    
    (set-field! f_levelNumberCharArray this (JR.get-field f_NULL_CHAR_ARRAY (NullUtil.jm_getInstance_0)))
    
    
    
    (let ([_LEVEL JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_primitiveLongUtil this (PrimitiveLongUtil.jm_createPowerOfTen_1 1000))
        (set! _LEVEL "Lv ")
        (JR.set-field! f_levelString this (JR.toCharArray _LEVEL))
        (JR.set-field! f_maxlevel this _maxlevel)
        (JR.set-field! f_level this _maxlevel)
        (JR.send this jm_update_0)
        (JR.set-field! f_updateMaxHeight this 14))))
(define (LevelHudWidget.jnew_3 _maxlevel _location _direction)
  (JR.clinitChain BasicHud%)
  (define this (new LevelHudWidget% [jclass "LevelHudWidget"]))
  (LevelHudWidget.jinit_3 this _maxlevel _location _direction)
  this)

(define (LevelHudWidget.jm_createHud_3 _maxlevel _location _direction)
  (JR.clinitChain BasicHud%)
    (let ()
      (let/ec jreturn
        (jreturn (LevelHudWidget.jnew_3 _maxlevel _location _direction)))))



