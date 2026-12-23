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
;; package org.allbinary.graphics.j2me.workarea.canvas

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define Grid%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.canvas.Grid")
    (field [f_grid JR.null])
    (field [f_isGridOn #f])
    (field [f_isGridPossible #f])
    (field [f_zoom 0])
    (field [f_isChanged #f])
    (define/public (jm_isGridOn_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isGridOn this)))))
    (define/public (jm_isGridPossible_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isGridPossible this)))))
    (define/public (jm_getGrid_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_grid this)))))
    (define/public (jm_getZoom_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_zoom this)))))
    (define/public (jm_showGrid_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isGridOn this _value))))
    (define/public (jm_setZoom_1 _zoom)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_zoom this _zoom)
        (when (< (JR.get-field f_zoom this) 1)
            (begin
            (set! _zoom 1)))
        (JR.set-field! f_isChanged this #t))))))
(define (Grid.jclassValue) Grid%)
(JR.registerType "Grid" Grid%)

(define (Grid.jinit_0 this)
    
    (set-field! f_isGridOn this #t)
    (set-field! f_isGridPossible this #f)
    (set-field! f_zoom this 3)
    (set-field! f_isChanged this #t)
    (let ()
      (let/ec jreturn (void))))
(define (Grid.jnew_0)
  (define this (new Grid% [jclass "Grid"]))
  (Grid.jinit_0 this)
  this)

(define (Grid.jinit_1 this _grid)
    
    (set-field! f_isGridOn this #t)
    (set-field! f_isGridPossible this #f)
    (set-field! f_zoom this 3)
    (set-field! f_isChanged this #t)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_grid this (JR.get-field f_grid _grid))
        (JR.send this jm_showGrid_1 (JR.get-field f_isGridOn _grid))
        (JR.set-field! f_isGridPossible this (JR.get-field f_isGridPossible _grid))
        (JR.send this jm_setZoom_1 (JR.send _grid jm_getZoom_0)))))
(define (Grid.jnew_1 _grid)
  (define this (new Grid% [jclass "Grid"]))
  (Grid.jinit_1 this _grid)
  this)



