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
;; package org.allbinary.game.layer.geological.resources

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface.rkt"))

(define GeologicalGeographicMapCellPositionFactoryInitVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactoryInitVisitor")
    (define/public (jm_visit_2 _tiledLayer _cellPosition)
    (let ([_geologicalGeographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _geologicalGeographicMapCellPosition _cellPosition)
        (JR.send (JR.send _geologicalGeographicMapCellPosition jm_getGeologicalResource_0) jm_init_0))))))
(define (GeologicalGeographicMapCellPositionFactoryInitVisitor.jclassValue) GeologicalGeographicMapCellPositionFactoryInitVisitor%)
(JR.registerType "GeologicalGeographicMapCellPositionFactoryInitVisitor" GeologicalGeographicMapCellPositionFactoryInitVisitor%)

(define (GeologicalGeographicMapCellPositionFactoryInitVisitor.jinit_0 this)
  (void))
(define (GeologicalGeographicMapCellPositionFactoryInitVisitor.jnew_0)
  (define this (new GeologicalGeographicMapCellPositionFactoryInitVisitor% [jclass "GeologicalGeographicMapCellPositionFactoryInitVisitor"]))
  (GeologicalGeographicMapCellPositionFactoryInitVisitor.jinit_0 this)
  this)



