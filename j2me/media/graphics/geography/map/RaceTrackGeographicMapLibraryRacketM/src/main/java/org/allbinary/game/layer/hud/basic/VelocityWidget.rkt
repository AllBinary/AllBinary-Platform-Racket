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
;; package org.allbinary.game.layer.hud.basic

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil.rkt" (OpenGLFeatureUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_defaultStringWidth_2)])
(lazy-require ["../../../../../../org/allbinary/logic/math/MathUtil.rkt" (MathUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/PrimitiveLongSingleton.rkt" (PrimitiveLongSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/PrimitiveLongUtil.rkt" (PrimitiveLongUtil.jm_createPowerOfTen_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"))

(define VelocityWidget%
  (class BasicHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.hud.basic.VelocityWidget")
    (inherit/super jm_paintDXY_9)
    (field [f_KILOMETERS_PER_HOUR_STR JR.null])
    (field [f_totalChars 0])
    (field [f_velocity 0])
    (field [f_maxVelocity 0])
    (field [f_string JR.null])
    (field [f_totalDigits 0])
    (field [f_powerOfTenVelocity 0])
    (field [f_primitiveLongUtil JR.null])
    (field [f_offset 0])
    (field [f_offset2 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_updateMaxWidth this (JR.i32 (* (JR.send _font jm_getSize_0) (JR.i32 (+ (JR.i32 (+ 5 (JR.send (MathUtil.jm_getInstance_0) jm_getTotalDigits_1 (JR.get-field f_powerOfTenVelocity this)))) 1)))))
        (super jm_updateMeasurement_1 _graphics)
        (JR.set-field! f_offset this (JR.i32 (+ (MyFontProcessor.jm_defaultStringWidth_2 _font (JR.send (JR.get-field f_primitiveLongUtil this) jm_getMaxDigits_0)) (MyFontProcessor.jm_defaultStringWidth_2 _font 2))))
        (JR.set-field! f_offset2 this (JR.i32 (- (JR.i32 (- (JR.get-field f_offset this) (MyFontProcessor.jm_defaultStringWidth_2 _font (JR.get-field f_totalDigits this)))) (MyFontProcessor.jm_defaultStringWidth_2 _font 2)))))))
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_velocity this)))))
    (define/public (jm_add_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send this jm_set_1 (JR.i32 (+ (JR.get-field f_velocity this) _value))))))
    (define/public (jm_set_1 _value)
    (let ([_lastVelocity JR.null])
      (let/ec jreturn
        (set! _lastVelocity (JR.get-field f_velocity this))
        (JR.set-field! f_velocity this _value)
        (when (> (JR.get-field f_velocity this) (JR.get-field f_maxVelocity this))
            (begin
            (JR.set-field! f_velocity this 0)))
        (when (not (= _lastVelocity (JR.get-field f_velocity this)))
            (begin
            (JR.set-field! f_string this (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCharArray_1 (JR.i32 (* (JR.get-field f_velocity this) 18))))
            (if (JR.send (OpenGLFeatureUtil.jm_getInstance_0) jm_isAnyThreed_0)
                (begin
                (JR.set-field! f_totalDigits this (JR.i32 (+ (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCurrentTotalDigits_0) 1))))
                (begin
                (JR.set-field! f_totalDigits this (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCurrentTotalDigits_0))))
            (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this)))))))
    (define/public (jm_reduce_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send this jm_set_1 (JR.i32 (- (JR.get-field f_velocity this) _value))))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paintDXY_9 _graphics (JR.get-field f_string this) 0 (JR.get-field f_totalDigits this) (JR.get-field f_KILOMETERS_PER_HOUR_STR this) 0 (JR.get-field f_totalChars this) (JR.get-field f_offset2 this) (JR.get-field f_offset this)))))))
(define (VelocityWidget.jclassValue) VelocityWidget%)
(JR.registerType "VelocityWidget" VelocityWidget%)

(JR.registerClass! VelocityWidget% BasicHud% #f)

(define (VelocityWidget.jinit_4 this _powerOfTenVelocity _location _direction _basicColor)
  (BasicHud.jinit_4 this _location _direction 2 _basicColor)
    (set-field! f_KILOMETERS_PER_HOUR_STR this (JR.typedArray #\C (vector 32 (char->integer #\k) (char->integer #\m) (char->integer #\/) (char->integer #\h))))
    (set-field! f_totalChars this (JR.length (JR.get-field f_KILOMETERS_PER_HOUR_STR this)))
    
    
    (set-field! f_string this (JR.get-field f_ZERO (PrimitiveLongSingleton.jm_getInstance_0)))
    (set-field! f_totalDigits this 1)
    
    
    (set-field! f_offset this 0)
    (set-field! f_offset2 this 0)
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_powerOfTenVelocity this _powerOfTenVelocity)
        (JR.set-field! f_maxVelocity this _powerOfTenVelocity)
        (JR.set-field! f_velocity this 0)
        (JR.set-field! f_primitiveLongUtil this (PrimitiveLongUtil.jm_createPowerOfTen_1 _powerOfTenVelocity))
        (JR.set-field! f_updateMaxHeight this 14))))
(define (VelocityWidget.jnew_4 _powerOfTenVelocity _location _direction _basicColor)
  (JR.clinitChain BasicHud%)
  (define this (new VelocityWidget% [jclass "VelocityWidget"]))
  (VelocityWidget.jinit_4 this _powerOfTenVelocity _location _direction _basicColor)
  this)



