#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.view

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/view/ViewPosition.rkt")
(lazy-require ["../../../../org/allbinary/layer/NullLayer.rkt" (NullLayer.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/view/ViewPosition.rkt"))

(define TileLayerPositionIntoViewPosition%
  (class ViewPosition%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.view.TileLayerPositionIntoViewPosition")
    (field [f_tiledLayer JR.null])
    (define/override (jm_getX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (super jm_getX_0) (JR.send (JR.get-field f_tiledLayer this) jm_getXP_0)))))))
    (define/override (jm_getY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (super jm_getY_0) (JR.send (JR.get-field f_tiledLayer this) jm_getYP_0)))))))
    (define/override (jm_getZ_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (super jm_getZ_0) (JR.send (JR.get-field f_tiledLayer this) jm_getZP_0)))))))
    (define/public (jm_setTiledLayer_1 _tiledLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tiledLayer this _tiledLayer))))))
(define (TileLayerPositionIntoViewPosition.jclassValue) TileLayerPositionIntoViewPosition%)
(JR.registerType "TileLayerPositionIntoViewPosition" TileLayerPositionIntoViewPosition%)

(JR.registerClass! TileLayerPositionIntoViewPosition% ViewPosition% #f)

(define (TileLayerPositionIntoViewPosition.jinit_0 this)
  (ViewPosition.jinit_3 this 0 0 0)
    (set-field! f_tiledLayer this (NullLayer.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (TileLayerPositionIntoViewPosition.jnew_0)
  (JR.clinitChain ViewPosition%)
  (define this (new TileLayerPositionIntoViewPosition% [jclass "TileLayerPositionIntoViewPosition"]))
  (TileLayerPositionIntoViewPosition.jinit_0 this)
  this)



