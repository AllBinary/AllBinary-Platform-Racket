#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.behavior.topview.placement

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TileMapPlacementVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor")
    (define/public (jm_visit_2 _lastMap _mapData)
    (let ()
      (let/ec jreturn (void))))))
(define (TileMapPlacementVisitor.jclassValue) TileMapPlacementVisitor%)
(JR.registerType "TileMapPlacementVisitor" TileMapPlacementVisitor%)

(define (TileMapPlacementVisitor.jinit_0 this)
  (void))
(define (TileMapPlacementVisitor.jnew_0)
  (define this (new TileMapPlacementVisitor% [jclass "TileMapPlacementVisitor"]))
  (TileMapPlacementVisitor.jinit_0 this)
  this)



