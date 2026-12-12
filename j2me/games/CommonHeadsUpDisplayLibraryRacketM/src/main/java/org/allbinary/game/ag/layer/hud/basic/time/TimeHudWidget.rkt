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
;; package org.allbinary.game.ag.layer.hud.basic.time

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt")
(lazy-require ["../../../../../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_defaultStringWidth_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/math/PrimitiveLongSingleton.rkt" (PrimitiveLongSingleton.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"))

(define TimeHudWidget%
  (class BasicHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.time.TimeHudWidget")
    (inherit/super jm_paintDX_8)
    (field [f_TIME_STRING JR.null])
    (field [f_TIME_CHAR_ARRAY JR.null])
    (field [f_offset 0])
    (field [f_string JR.null])
    (field [f_totalDigits 0])
    (field [f_timer JR.null])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_updateMaxWidth this (JR.i32 (* (JR.send _font jm_getSize_0) 5)))
        (JR.set-field! f_offset this (JR.i32 (+ (JR.send _font jm_stringWidth_1 (JR.get-field f_TIME_STRING this)) (MyFontProcessor.jm_defaultStringWidth_2 _font 3))))
        (super jm_updateMeasurement_1 _graphics))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_timer this) jm_update_0)
        (JR.send this jm_set_0))))
    (define/public (jm_set_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_string this (JR.send (JR.get-field f_timer this) jm_getTimeChars_0))
        (JR.set-field! f_totalDigits this (JR.send (JR.get-field f_timer this) jm_getCurrentTotalDigits_0)))))
    (define/public (jm_getTimer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timer this)))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paintDX_8 _graphics (JR.get-field f_TIME_CHAR_ARRAY this) 0 (JR.length (JR.get-field f_TIME_CHAR_ARRAY this)) (JR.get-field f_string this) 0 (JR.get-field f_totalDigits this) (JR.get-field f_offset this)))))))
(define (TimeHudWidget.jclassValue) TimeHudWidget%)
(JR.registerType "TimeHudWidget" TimeHudWidget%)

(JR.registerClass! TimeHudWidget% BasicHud% #f)

(define (TimeHudWidget.jinit_5 this _location _direction _bufferZone _basicColor _timer)
  (BasicHud.jinit_4 this _location _direction _bufferZone _basicColor)
    (set-field! f_TIME_STRING this "Time ")
    (set-field! f_TIME_CHAR_ARRAY this (JR.typedArray #\C (vector (char->integer #\T) (char->integer #\i) (char->integer #\m) (char->integer #\e) 32)))
    
    (set-field! f_string this (JR.get-field f_ZERO (PrimitiveLongSingleton.jm_getInstance_0)))
    (set-field! f_totalDigits this 1)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_timer this _timer)
        (JR.send this jm_set_0)
        (JR.set-field! f_updateMaxHeight this 14))))
(define (TimeHudWidget.jnew_5 _location _direction _bufferZone _basicColor _timer)
  (JR.clinitChain BasicHud%)
  (define this (new TimeHudWidget% [jclass "TimeHudWidget"]))
  (TimeHudWidget.jinit_5 this _location _direction _bufferZone _basicColor _timer)
  this)

(define (TimeHudWidget.jm_getInstance_4 _location _direction _basicColor _timer)
  (JR.clinitChain BasicHud%)
    (let ()
      (let/ec jreturn
        (jreturn (TimeHudWidget.jnew_5 _location _direction 2 _basicColor _timer)))))



