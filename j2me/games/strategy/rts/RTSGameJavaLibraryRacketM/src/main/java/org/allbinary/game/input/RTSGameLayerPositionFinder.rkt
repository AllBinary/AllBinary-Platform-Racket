#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./LayerPositionFinderInterface.rkt")
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./LayerPositionFinderInterface.rkt"))

(define RTSGameLayerPositionFinder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.RTSGameLayerPositionFinder")
    (define/public (jm_getLayerInterface_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (DropCellPositionHistory.jm_getInstance_0) jm_getLayerInterface_1 _geographicMapCellPosition)))))))
(define (RTSGameLayerPositionFinder.jclassValue) RTSGameLayerPositionFinder%)
(JR.registerType "RTSGameLayerPositionFinder" RTSGameLayerPositionFinder%)

(define RTSGameLayerPositionFinder.jcell_instance 'jnone)
(define (RTSGameLayerPositionFinder.jstatic_instance)
  (when (eq? RTSGameLayerPositionFinder.jcell_instance 'jnone) (set! RTSGameLayerPositionFinder.jcell_instance (RTSGameLayerPositionFinder.jnew_0)))
  RTSGameLayerPositionFinder.jcell_instance)
(define (RTSGameLayerPositionFinder.jsetstatic_instance value) (set! RTSGameLayerPositionFinder.jcell_instance value))

(define (RTSGameLayerPositionFinder.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (RTSGameLayerPositionFinder.jnew_0)
  (define this (new RTSGameLayerPositionFinder% [jclass "RTSGameLayerPositionFinder"]))
  (RTSGameLayerPositionFinder.jinit_0 this)
  this)

(define (RTSGameLayerPositionFinder.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RTSGameLayerPositionFinder.jstatic_instance)))))



