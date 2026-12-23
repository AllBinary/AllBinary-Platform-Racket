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
  "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.rkt"))

(define GeologicalGeographicMapCellPosition%
  (class GeographicMapCellPosition%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition")
    (field [f_geologicalResource JR.null])
    (define/public (jm_getGeologicalResource_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geologicalResource this)))))))
(define (GeologicalGeographicMapCellPosition.jclassValue) GeologicalGeographicMapCellPosition%)
(JR.registerType "GeologicalGeographicMapCellPosition" GeologicalGeographicMapCellPosition%)

(JR.registerClass! GeologicalGeographicMapCellPosition% GeographicMapCellPosition% #f)

(define (GeologicalGeographicMapCellPosition.jinit_7 this _column _row _columns _rows _width _height _geologicalResource)
  (GeographicMapCellPosition.jinit_6 this _column _row _columns _rows _width _height)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_geologicalResource this _geologicalResource))))
(define (GeologicalGeographicMapCellPosition.jnew_7 _column _row _columns _rows _width _height _geologicalResource)
  (JR.clinitChain GeographicMapCellPosition%)
  (define this (new GeologicalGeographicMapCellPosition% [jclass "GeologicalGeographicMapCellPosition"]))
  (GeologicalGeographicMapCellPosition.jinit_7 this _column _row _columns _rows _width _height _geologicalResource)
  this)



