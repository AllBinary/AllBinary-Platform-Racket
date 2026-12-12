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
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/Paintable.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

;J2SEForJ2ME
(define OwnershipPaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.paint.OwnershipPaintable")
    (field [f_logUtil JR.null])
    (field [f_displayInfo JR.null])
    (field [f_myFontProcessor JR.null])
    (field [f_COPYRIGHT JR.null])
    (field [f_basicColor JR.null])
    (field [f_color 0])
    (field [f_anchor 0])
    (field [f_COPYRIGHT_Y 0])
    (field [f_beginWidth 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_COPYRIGHT_Y this (JR.i32 (* 2 (JR.send _font jm_getHeight_0))))
        (JR.set-field! f_beginWidth this (arithmetic-shift (JR.send _font jm_stringWidth_1 (JR.get-field f_COPYRIGHT this)) (- (bitwise-and 1 31))))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicColor this _basicColor)
        (JR.set-field! f_color this (JR.valueCall _basicColor 'jm_intValue_0)))))
    (define/public (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicColor this)))))
    (define/override (jm_paint_1 _graphics)
    (let ([_halfWidth JR.null][_height JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (JR.send _graphics jm_setColor_1 (JR.get-field f_color this))
        (set! _halfWidth (JR.send (JR.get-field f_displayInfo this) jm_getLastHalfWidth_0))
        (set! _height (JR.send (JR.get-field f_displayInfo this) jm_getLastHeight_0))
        (JR.send _graphics jm_drawString_4 (JR.get-field f_COPYRIGHT this) (JR.i32 (- _halfWidth (JR.get-field f_beginWidth this))) (JR.i32 (- _height (JR.get-field f_COPYRIGHT_Y this))) (JR.get-field f_anchor this)))))))
(define (OwnershipPaintable.jclassValue) OwnershipPaintable%)
(JR.registerType "OwnershipPaintable" OwnershipPaintable%)

(JR.registerClass! OwnershipPaintable% Paintable% #f)

(define (OwnershipPaintable.jinit_0 this)
  (Paintable.jinit_0 this)
    (JR.set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (JR.set-field! f_displayInfo this (DisplayInfoSingleton.jm_getInstance_0))
    (JR.set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (JR.set-field! f_COPYRIGHT this "AllBinary Copyright (c) 2011")
    (JR.set-field! f_basicColor this (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)))
    (JR.set-field! f_color this (JR.valueCall (JR.get-field f_basicColor this) 'jm_intValue_0))
    (JR.set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    
    
    (let ()
      (let/ec jreturn (void))))
(define (OwnershipPaintable.jnew_0)
  (JR.clinitChain Paintable%)
  (define this (new OwnershipPaintable% [jclass "OwnershipPaintable"]))
  (OwnershipPaintable.jinit_0 this)
  this)

(define (OwnershipPaintable.jm_getInstance_0)
  (JR.clinitChain Paintable%)
    (let ()
      (let/ec jreturn
        (jreturn (OwnershipPaintable.jnew_0)))))



