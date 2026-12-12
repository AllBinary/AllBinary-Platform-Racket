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
;; package org.allbinary.game.ag.layer.hud.basic

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"
  "../../../../../../../org/allbinary/graphics/paint/PaintableInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/game/graphics/hud/BasicHudFactory.rkt" (BasicHudFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_defaultCharWidth_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/math/PrimitiveLongSingleton.rkt" (PrimitiveLongSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/math/PrimitiveLongUtil.rkt" (PrimitiveLongUtil.jm_createPowerOfTen_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/graphics/paint/PaintableInterface.rkt"))

(define NumberStringHud%
  (class BasicHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.NumberStringHud")
    (inherit/super jm_paintDX_8)
    (field [f_primitiveLongUtil JR.null])
    (field [f_prependString JR.null])
    (field [f_PREPEND_STRING JR.null])
    (field [f_value 0])
    (field [f_max 0])
    (field [f_offset 0])
    (field [f_valueString JR.null])
    (field [f_valueTotalDigits 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_offset this (JR.i32 (+ (JR.send _font jm_stringWidth_1 (JR.get-field f_prependString this)) (MyFontProcessor.jm_defaultCharWidth_1 _font))))
        (super jm_updateMeasurement_1 _graphics))))
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_add_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send this jm_set_1 (JR.i32 (+ (JR.get-field f_value this) _value))))))
    (define/public (jm_set_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_value this _value)
        (when (> (JR.get-field f_value this) (JR.get-field f_max this))
            (begin
            (JR.set-field! f_value this 0)))
        (JR.set-field! f_valueString this (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCharArray_1 (JR.get-field f_value this)))
        (JR.set-field! f_valueTotalDigits this (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCurrentTotalDigits_0)))))
    (define/public (jm_reduce_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send this jm_set_1 (JR.i32 (- (JR.get-field f_value this) _value))))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paintDX_8 _graphics (JR.get-field f_PREPEND_STRING this) 0 (JR.length (JR.get-field f_PREPEND_STRING this)) (JR.get-field f_valueString this) 0 (JR.get-field f_valueTotalDigits this) (JR.get-field f_offset this)))))
    (define/public (jm_paintXY_3 _graphics _x _y)
    (let ([_charArray JR.null][_len JR.null][_charArray2 JR.null][_len2 JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (set! _charArray (JR.get-field f_PREPEND_STRING this))
        (set! _len (JR.length (JR.get-field f_PREPEND_STRING this)))
        (set! _charArray2 (JR.get-field f_valueString this))
        (set! _len2 (JR.get-field f_valueTotalDigits this))
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP_2 _graphics (JR.send this jm_getBasicColorP_0))
        (JR.send _graphics jm_drawChars_6 _charArray 0 _len _x _y 0)
        (JR.send _graphics jm_drawChars_6 _charArray2 0 _len2 (JR.i32 (- _x (JR.get-field f_offset this))) _y 0))))
    (define/public (jm_paintThreed_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (NumberStringHud.jclassValue) NumberStringHud%)
(JR.registerType "NumberStringHud" NumberStringHud%)

(JR.registerClass! NumberStringHud% BasicHud% #f)

(define (NumberStringHud.jinit_6 this _prependString _max _location _direction _bufferZone _basicColor)
  (BasicHud.jinit_4 this _location _direction _bufferZone _basicColor)
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_prependString this _prependString)
        (JR.set-field! f_PREPEND_STRING this (JR.toCharArray _prependString))
        (JR.set-field! f_valueString this (vector-ref (JR.get-field f_NUMBER_CHAR_ARRAYS (PrimitiveLongSingleton.jm_getInstance_0)) 0))
        (JR.set-field! f_primitiveLongUtil this (PrimitiveLongUtil.jm_createPowerOfTen_1 (JR.i32 (+ _max 1))))
        (JR.set-field! f_max this _max)
        (JR.set-field! f_value this 0)
        (when (= _direction 0)
            (begin
            (raise (JR.newException "RuntimeException" (JR.get-field f_DIRECTION_EXCEPTION (BasicHudFactory.jm_getInstance_0)))))))))
(define (NumberStringHud.jnew_6 _prependString _max _location _direction _bufferZone _basicColor)
  (JR.clinitChain BasicHud%)
  (define this (new NumberStringHud% [jclass "NumberStringHud"]))
  (NumberStringHud.jinit_6 this _prependString _max _location _direction _bufferZone _basicColor)
  this)



