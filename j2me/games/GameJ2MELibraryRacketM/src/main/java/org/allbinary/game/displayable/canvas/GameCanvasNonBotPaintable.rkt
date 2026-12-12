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
  "../../../../../org/allbinary/graphics/paint/Paintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/paint/Paintable.rkt"))

(define GameCanvasNonBotPaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.GameCanvasNonBotPaintable")
    (field [f_gameCanvas JR.null])
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gameCanvas this) jm_nonBotPaint_1 _graphics))))))
(define (GameCanvasNonBotPaintable.jclassValue) GameCanvasNonBotPaintable%)
(JR.registerType "GameCanvasNonBotPaintable" GameCanvasNonBotPaintable%)

(JR.registerClass! GameCanvasNonBotPaintable% Paintable% #f)

(define (GameCanvasNonBotPaintable.jinit_1 this _gameCanvas)
  (Paintable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameCanvas this _gameCanvas))))
(define (GameCanvasNonBotPaintable.jnew_1 _gameCanvas)
  (JR.clinitChain Paintable%)
  (define this (new GameCanvasNonBotPaintable% [jclass "GameCanvasNonBotPaintable"]))
  (GameCanvasNonBotPaintable.jinit_1 this _gameCanvas)
  this)



