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
  "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"
  "../../../../org/allbinary/graphics/paint/Paintable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/Paintable.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"))

(define ColorFillBasePaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.paint.ColorFillBasePaintable")
    (field [f_basicColor JR.null])
    (field [f_colorP 0])
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicColor this _basicColor)
        (JR.send this jm_setColor_1 (JR.valueCall (JR.send this jm_getBasicColorP_0) 'jm_intValue_0)))))
    (define/public (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicColor this)))))
    (define/public (jm_getColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorP this)))))
    (define/public (jm_setColor_1 _color)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorP this _color))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (ColorFillBasePaintable.jclassValue) ColorFillBasePaintable%)
(JR.registerType "ColorFillBasePaintable" ColorFillBasePaintable%)

(JR.registerClass! ColorFillBasePaintable% Paintable% #f)

(define (ColorFillBasePaintable.jinit_1 this _basicColor)
  (Paintable.jinit_0 this)
    (JR.set-field! f_basicColor this (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setBasicColorP_1 _basicColor))))
(define (ColorFillBasePaintable.jnew_1 _basicColor)
  (JR.clinitChain Paintable%)
  (define this (new ColorFillBasePaintable% [jclass "ColorFillBasePaintable"]))
  (ColorFillBasePaintable.jinit_1 this _basicColor)
  this)



