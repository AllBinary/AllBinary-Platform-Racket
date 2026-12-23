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
;; package org.allbinary.bounds

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./LayerBounds.rkt")
(provide (all-defined-out))
(provide (all-from-out "./LayerBounds.rkt"))

(define RectangleLayerBounds%
  (class LayerBounds%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.bounds.RectangleLayerBounds")
    (define/override (jm_visit_1 _boundsVisitorInterface)
    (let ()
      (let/ec jreturn
        (when (> (JR.send _boundsVisitorInterface jm_getX_0) (JR.send (JR.get-field f_rectangle this) jm_getMaxX_0))
            (begin
            (JR.send _boundsVisitorInterface jm_maxX_0)))
        (when (> (JR.send _boundsVisitorInterface jm_getY_0) (JR.send (JR.get-field f_rectangle this) jm_getMaxY_0))
            (begin
            (JR.send _boundsVisitorInterface jm_maxY_0)))
        (when (< (JR.send _boundsVisitorInterface jm_getX_0) (JR.send (JR.send (JR.get-field f_rectangle this) jm_getPoint_0) jm_getX_0))
            (begin
            (JR.send _boundsVisitorInterface jm_minX_0)))
        (when (< (JR.send _boundsVisitorInterface jm_getY_0) (JR.send (JR.send (JR.get-field f_rectangle this) jm_getPoint_0) jm_getY_0))
            (begin
            (JR.send _boundsVisitorInterface jm_minY_0))))))))
(define (RectangleLayerBounds.jclassValue) RectangleLayerBounds%)
(JR.registerType "RectangleLayerBounds" RectangleLayerBounds%)

(JR.registerClass! RectangleLayerBounds% LayerBounds% #f)

(define (RectangleLayerBounds.jinit_1 this _rectangle)
  (LayerBounds.jinit_1 this _rectangle)
    (let ()
      (let/ec jreturn
        (void))))
(define (RectangleLayerBounds.jnew_1 _rectangle)
  (JR.clinitChain LayerBounds%)
  (define this (new RectangleLayerBounds% [jclass "RectangleLayerBounds"]))
  (RectangleLayerBounds.jinit_1 this _rectangle)
  this)



