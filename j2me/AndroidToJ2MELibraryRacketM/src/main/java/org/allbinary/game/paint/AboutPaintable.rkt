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
;; package org.allbinary.game.paint

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "../../../../org/allbinary/graphics/paint/Paintable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/Paintable.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

;AndroidToJ2ME
(define AboutPaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.paint.AboutPaintable")
    (field [f_displayInfoSingleton JR.null])
    (field [f_ABOUT JR.null])
    (field [f_info JR.null])
    (field [f_developers JR.null])
    (field [f_paintableArray JR.null])
    (field [f_myFontProcessor JR.null])
    (field [f_charHeight 0])
    (field [f_aboutBeginWidth 0])
    (field [f_infoBeginWidth JR.null])
    (field [f_developersBeginWidth JR.null])
    (field [f_anchor 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null][_infoSize JR.null][_index JR.null][_size JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_charHeight this (JR.send _font jm_getHeight_0))
        (JR.set-field! f_aboutBeginWidth this (arithmetic-shift (JR.send _font jm_stringWidth_1 (JR.get-field f_ABOUT this)) (- (bitwise-and 1 31))))
        (set! _infoSize (JR.length (JR.get-field f_info this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _infoSize)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_infoBeginWidth this) _index (arithmetic-shift (JR.send _font jm_stringWidth_1 (vector-ref (JR.get-field f_info this) _index)) (- (bitwise-and 1 31)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size (JR.length (JR.get-field f_developers this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_developersBeginWidth this) _index (arithmetic-shift (JR.send _font jm_stringWidth_1 (vector-ref (JR.get-field f_developers this) _index)) (- (bitwise-and 1 31)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/public (jm_getPaintableArrayInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_paintableArray this)))))
    (define/override (jm_paint_1 _graphics)
    (let ([_halfWidth JR.null][_infoSize JR.null][_index JR.null][_size JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (set! _halfWidth (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastHalfWidth_0))
        (JR.send _graphics jm_drawString_4 (JR.get-field f_ABOUT this) (JR.i32 (- _halfWidth (JR.get-field f_aboutBeginWidth this))) (JR.i32 (* 2 (JR.get-field f_charHeight this))) (JR.get-field f_anchor this))
        (set! _infoSize (JR.length (JR.get-field f_info this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _infoSize)
                (let/ec jcontinue
            (JR.send _graphics jm_drawString_4 (vector-ref (JR.get-field f_info this) _index) (JR.i32 (- _halfWidth (vector-ref (JR.get-field f_infoBeginWidth this) _index))) (JR.i32 (* (JR.i32 (+ 4 _index)) (JR.get-field f_charHeight this))) (JR.get-field f_anchor this)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size (JR.length (JR.get-field f_developers this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _graphics jm_drawString_4 (vector-ref (JR.get-field f_developers this) _index) (JR.i32 (- _halfWidth (vector-ref (JR.get-field f_developersBeginWidth this) _index))) (JR.i32 (* (JR.i32 (+ (JR.i32 (+ 5 _infoSize)) _index)) (JR.get-field f_charHeight this))) (JR.get-field f_anchor this)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (AboutPaintable.jclassValue) AboutPaintable%)
(JR.registerType "AboutPaintable" AboutPaintable%)

(JR.registerClass! AboutPaintable% Paintable% #f)

(define (AboutPaintable.jinit_2 this _info _developers)
  (Paintable.jinit_0 this)
    (set-field! f_displayInfoSingleton this (DisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_ABOUT this (JR.get-field f_ABOUT (CanvasStrings.jm_getInstance_0)))
    
    
    (set-field! f_paintableArray this (vector this))
    (set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    
    
    
    
    (set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_info this _info)
        (JR.set-field! f_infoBeginWidth this (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_info this))))
        (JR.set-field! f_developers this _developers)
        (JR.set-field! f_developersBeginWidth this (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_developers this)))))))
(define (AboutPaintable.jnew_2 _info _developers)
  (JR.clinitChain Paintable%)
  (define this (new AboutPaintable% [jclass "AboutPaintable"]))
  (AboutPaintable.jinit_2 this _info _developers)
  this)

(define (AboutPaintable.jm_getInstance_2 _info _developers)
  (JR.clinitChain Paintable%)
    (let ()
      (let/ec jreturn
        (jreturn (AboutPaintable.jnew_2 _info _developers)))))



