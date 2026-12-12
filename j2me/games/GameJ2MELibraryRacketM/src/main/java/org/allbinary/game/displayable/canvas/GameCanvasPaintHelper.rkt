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
  "../../../../../org/allbinary/graphics/paint/ProcessPaintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/paint/ProcessPaintable.rkt"))

(define GameCanvasPaintHelper%
  (class ProcessPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.GameCanvasPaintHelper")
    (field [f_gameCanvas JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gameCanvas this) jm_draw_1 _graphics))))))
(define (GameCanvasPaintHelper.jclassValue) GameCanvasPaintHelper%)
(JR.registerType "GameCanvasPaintHelper" GameCanvasPaintHelper%)

(JR.registerClass! GameCanvasPaintHelper% ProcessPaintable% #f)

(define (GameCanvasPaintHelper.jinit_1 this _gameCanvas)
  (ProcessPaintable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameCanvas this _gameCanvas))))
(define (GameCanvasPaintHelper.jnew_1 _gameCanvas)
  (JR.clinitChain ProcessPaintable%)
  (define this (new GameCanvasPaintHelper% [jclass "GameCanvasPaintHelper"]))
  (GameCanvasPaintHelper.jinit_1 this _gameCanvas)
  this)



