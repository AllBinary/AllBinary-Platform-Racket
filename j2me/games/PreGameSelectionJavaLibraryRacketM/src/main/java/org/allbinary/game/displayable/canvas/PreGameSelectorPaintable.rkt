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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/paint/InitUpdatePaintable.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/draw/CanvasDrawLineString.rkt" (CanvasDrawLineString.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/paint/InitUpdatePaintable.rkt"))

(define PreGameSelectorPaintable%
  (class InitUpdatePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.PreGameSelectorPaintable")
    (field [f_title JR.null])
    (field [f_canvasDrawLineString JR.null])
    (field [f_preGameScrollSelectionForm JR.null])
    (define/override (jm_update_0)
    (let ([_displayInfo JR.null])
      (let/ec jreturn
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (JR.set-field! f_canvasDrawLineString this (CanvasDrawLineString.jnew_2 (JR.send _displayInfo jm_getLastHalfWidth_0) 0)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_setColor_1 (JR.valueCall (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))
        (JR.send (JR.get-field f_canvasDrawLineString this) jm_paint_3 _graphics (JR.get-field f_title this) 0)
        (JR.send (JR.send this jm_getPreGameSelectionForm_0) jm_paint_1 _graphics))))
    (define/public (jm_getPreGameSelectionForm_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_preGameScrollSelectionForm this)))))))
(define (PreGameSelectorPaintable.jclassValue) PreGameSelectorPaintable%)
(JR.registerType "PreGameSelectorPaintable" PreGameSelectorPaintable%)

(JR.registerClass! PreGameSelectorPaintable% InitUpdatePaintable% #f)

(define (PreGameSelectorPaintable.jinit_2 this _title _preGameScrollSelectionForm)
  (InitUpdatePaintable.jinit_0 this)
    
    
    
    (let ([_displayInfo JR.null])
      (let/ec jreturn
        (JR.set-field! f_title this _title)
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (JR.set-field! f_canvasDrawLineString this (CanvasDrawLineString.jnew_2 (JR.send _displayInfo jm_getLastHalfWidth_0) 0))
        (JR.set-field! f_preGameScrollSelectionForm this _preGameScrollSelectionForm))))
(define (PreGameSelectorPaintable.jnew_2 _title _preGameScrollSelectionForm)
  (JR.clinitChain InitUpdatePaintable%)
  (define this (new PreGameSelectorPaintable% [jclass "PreGameSelectorPaintable"]))
  (PreGameSelectorPaintable.jinit_2 this _title _preGameScrollSelectionForm)
  this)



