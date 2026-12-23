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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/graphics/CellPosition.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/graphics/CellPosition.rkt"))

(define GeographicMapCellPosition%
  (class CellPosition%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
    (field [f_point JR.null])
    (field [f_midPoint JR.null])
    (define/public (jm_getPoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_point this)))))
    (define/public (jm_getMidPoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_midPoint this)))))
    (define/public (jm_setMidPoint_1 _midPoint)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_midPoint this _midPoint))))))
(define (GeographicMapCellPosition.jclassValue) GeographicMapCellPosition%)
(JR.registerType "GeographicMapCellPosition" GeographicMapCellPosition%)

(JR.registerClass! GeographicMapCellPosition% CellPosition% #f)

(define (GeographicMapCellPosition.jinit_6 this _column _row _columns _rows _width _height)
  (CellPosition.jinit_4 this _column _row _columns _rows)
    
    
    (let ([_x JR.null][_y JR.null][_pointFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _x (JR.i32 (* (JR.send this jm_getColumn_0) _width)))
        (set! _y (JR.i32 (* (JR.send this jm_getRow_0) _height)))
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (JR.set-field! f_point this (JR.send _pointFactory jm_createXY_2 _x _y))
        (JR.set-field! f_midPoint this (JR.send _pointFactory jm_createXY_2 (JR.i32 (+ _x (arithmetic-shift _width (- (bitwise-and 1 31))))) (JR.i32 (+ _y (arithmetic-shift _height (- (bitwise-and 1 31))))))))))
(define (GeographicMapCellPosition.jnew_6 _column _row _columns _rows _width _height)
  (JR.clinitChain CellPosition%)
  (define this (new GeographicMapCellPosition% [jclass "GeographicMapCellPosition"]))
  (GeographicMapCellPosition.jinit_6 this _column _row _columns _rows _width _height)
  this)



