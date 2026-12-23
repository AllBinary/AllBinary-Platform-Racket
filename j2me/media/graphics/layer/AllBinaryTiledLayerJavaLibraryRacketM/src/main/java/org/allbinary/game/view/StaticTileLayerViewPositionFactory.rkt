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
  "../../../../org/allbinary/view/ViewPositionFactoryInterface.rkt")
(lazy-require ["./StaticTileLayerIntoPositionViewPosition.rkt" (StaticTileLayerIntoPositionViewPosition.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/view/ViewPositionFactoryInterface.rkt"))

(define StaticTileLayerViewPositionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.view.StaticTileLayerViewPositionFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StaticTileLayerIntoPositionViewPosition.jnew_0)))))))
(define (StaticTileLayerViewPositionFactory.jclassValue) StaticTileLayerViewPositionFactory%)
(JR.registerType "StaticTileLayerViewPositionFactory" StaticTileLayerViewPositionFactory%)

(define (StaticTileLayerViewPositionFactory.jinit_0 this)
  (void))
(define (StaticTileLayerViewPositionFactory.jnew_0)
  (define this (new StaticTileLayerViewPositionFactory% [jclass "StaticTileLayerViewPositionFactory"]))
  (StaticTileLayerViewPositionFactory.jinit_0 this)
  this)



