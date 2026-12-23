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
(lazy-require ["../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../org/allbinary/layer/NullLayer.rkt" (NullLayer.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/view/ViewPosition.rkt"))

(define StaticTileLayerIntoPositionViewPosition%
  (class ViewPosition%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition")
    (define/override (jm_getX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (super jm_getX_0) (JR.send (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer) jm_getXP_0)))))))
    (define/override (jm_getY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (super jm_getY_0) (JR.send (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer) jm_getYP_0)))))))
    (define/override (jm_getZ_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (super jm_getZ_0) (JR.send (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer) jm_getZP_0)))))))))
(define (StaticTileLayerIntoPositionViewPosition.jclassValue) StaticTileLayerIntoPositionViewPosition%)
(JR.registerType "StaticTileLayerIntoPositionViewPosition" StaticTileLayerIntoPositionViewPosition%)

(JR.registerClass! StaticTileLayerIntoPositionViewPosition% ViewPosition% #f)

(define StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer 'jnone)
(define (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer)
  (JR.clinitChain ViewPosition%)
  (when (eq? StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer 'jnone) (set! StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer (NullLayer.jm_getInstance_0)))
  StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer)
(define (StaticTileLayerIntoPositionViewPosition.jsetstatic_tiledLayer value)
  (JR.clinitChain ViewPosition%) (set! StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer value))

(define StaticTileLayerIntoPositionViewPosition.jcell_layer 'jnone)
(define (StaticTileLayerIntoPositionViewPosition.jstatic_layer)
  (JR.clinitChain ViewPosition%)
  (when (eq? StaticTileLayerIntoPositionViewPosition.jcell_layer 'jnone) (set! StaticTileLayerIntoPositionViewPosition.jcell_layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))
  StaticTileLayerIntoPositionViewPosition.jcell_layer)
(define (StaticTileLayerIntoPositionViewPosition.jsetstatic_layer value)
  (JR.clinitChain ViewPosition%) (set! StaticTileLayerIntoPositionViewPosition.jcell_layer value))

(define (StaticTileLayerIntoPositionViewPosition.jinit_0 this)
  (ViewPosition.jinit_3 this 0 0 0)
    (let ()
      (let/ec jreturn
        (void))))
(define (StaticTileLayerIntoPositionViewPosition.jnew_0)
  (JR.clinitChain ViewPosition%)
  (define this (new StaticTileLayerIntoPositionViewPosition% [jclass "StaticTileLayerIntoPositionViewPosition"]))
  (StaticTileLayerIntoPositionViewPosition.jinit_0 this)
  this)

(define (StaticTileLayerIntoPositionViewPosition.jm_setTiledLayer_1 _tiledLayer)
  (JR.clinitChain ViewPosition%)
    (let ()
      (let/ec jreturn
        (set! StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer _tiledLayer))))



