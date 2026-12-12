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
  "./ColorFillBasePaintable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ColorFillBasePaintable.rkt"))

(define ColorFillPaintable%
  (class ColorFillBasePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.paint.ColorFillPaintable")
    (field [f_displayInfoSingleton JR.null])
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_setColor_1 (JR.get-field f_colorP this))
        (JR.send _graphics jm_fillRect_4 0 0 (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastWidth_0) (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastHeight_0)))))))
(define (ColorFillPaintable.jclassValue) ColorFillPaintable%)
(JR.registerType "ColorFillPaintable" ColorFillPaintable%)

(JR.registerClass! ColorFillPaintable% ColorFillBasePaintable% #f)

(define (ColorFillPaintable.jinit_1 this _basicColor)
  (ColorFillBasePaintable.jinit_1 this _basicColor)
    (set-field! f_displayInfoSingleton this (DisplayInfoSingleton.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (ColorFillPaintable.jnew_1 _basicColor)
  (JR.clinitChain ColorFillBasePaintable%)
  (define this (new ColorFillPaintable% [jclass "ColorFillPaintable"]))
  (ColorFillPaintable.jinit_1 this _basicColor)
  this)



