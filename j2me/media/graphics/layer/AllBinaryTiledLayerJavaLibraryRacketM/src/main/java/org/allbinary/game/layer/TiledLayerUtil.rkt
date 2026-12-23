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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TiledLayerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.TiledLayerUtil")
    (define/public (jm_keepOnBorderdMapX_4 _terrainTiledLayer _x _width _mapBorderBufferWidth)
    (let ([_newX JR.null][_maxRight JR.null])
      (let/ec jreturn
        (set! _newX _x)
        (set! _maxRight (JR.i32 (- (JR.i32 (- (JR.send _terrainTiledLayer jm_getWidth_0) _width)) _mapBorderBufferWidth)))
        (when (> (JR.i32 (+ _x _width)) _maxRight)
            (begin
            (set! _newX _maxRight)))
        (when (< _x _mapBorderBufferWidth)
            (begin
            (set! _newX _mapBorderBufferWidth)))
        (jreturn _newX))))
    (define/public (jm_keepOnBorderdMapY_4 _terrainTiledLayer _y _height _mapBorderBufferHeight)
    (let ([_newY JR.null][_maxBottom JR.null])
      (let/ec jreturn
        (set! _newY _y)
        (set! _maxBottom (JR.i32 (- (JR.i32 (- (JR.send _terrainTiledLayer jm_getHeight_0) _height)) _mapBorderBufferHeight)))
        (when (> (JR.i32 (+ _y _height)) _maxBottom)
            (begin
            (set! _newY _maxBottom)))
        (when (< _y _mapBorderBufferHeight)
            (begin
            (set! _newY _mapBorderBufferHeight)))
        (jreturn _newY))))
    (define/public (jm_keepOnMapX_3 _terrainTiledLayer _x _width)
    (let ([_newX JR.null][_maxRight JR.null])
      (let/ec jreturn
        (set! _newX _x)
        (set! _maxRight (JR.i32 (- (JR.send _terrainTiledLayer jm_getWidth_0) _width)))
        (when (>= _x _maxRight)
            (begin
            (set! _newX _maxRight)))
        (when (< _x 0)
            (begin
            (set! _newX 0)))
        (jreturn _newX))))
    (define/public (jm_keepOnMapY_3 _terrainTiledLayer _y _height)
    (let ([_newY JR.null][_maxBottom JR.null])
      (let/ec jreturn
        (set! _newY _y)
        (set! _maxBottom (JR.i32 (- (JR.send _terrainTiledLayer jm_getHeight_0) _height)))
        (when (>= _y _maxBottom)
            (begin
            (set! _newY _maxBottom)))
        (when (< _y 0)
            (begin
            (set! _newY 0)))
        (jreturn _newY))))))
(define (TiledLayerUtil.jclassValue) TiledLayerUtil%)
(JR.registerType "TiledLayerUtil" TiledLayerUtil%)

(define TiledLayerUtil.jcell_instance 'jnone)
(define (TiledLayerUtil.jstatic_instance)
  (when (eq? TiledLayerUtil.jcell_instance 'jnone) (set! TiledLayerUtil.jcell_instance (TiledLayerUtil.jnew_0)))
  TiledLayerUtil.jcell_instance)
(define (TiledLayerUtil.jsetstatic_instance value) (set! TiledLayerUtil.jcell_instance value))

(define (TiledLayerUtil.jinit_0 this)
  (void))
(define (TiledLayerUtil.jnew_0)
  (define this (new TiledLayerUtil% [jclass "TiledLayerUtil"]))
  (TiledLayerUtil.jinit_0 this)
  this)

(define (TiledLayerUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TiledLayerUtil.jstatic_instance)))))



