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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./GeographicMapCellPositionFactoryInitVisitorInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GeographicMapCellPositionFactoryInitVisitorInterface.rkt"))

(define NoGeographicMapCellPositionFactoryInitVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.NoGeographicMapCellPositionFactoryInitVisitor")
    (define/public (jm_visit_2 _tiledLayer _cellPosition)
    (let ()
      (let/ec jreturn (void))))))
(define (NoGeographicMapCellPositionFactoryInitVisitor.jclassValue) NoGeographicMapCellPositionFactoryInitVisitor%)
(JR.registerType "NoGeographicMapCellPositionFactoryInitVisitor" NoGeographicMapCellPositionFactoryInitVisitor%)

(define (NoGeographicMapCellPositionFactoryInitVisitor.jinit_0 this)
  (void))
(define (NoGeographicMapCellPositionFactoryInitVisitor.jnew_0)
  (define this (new NoGeographicMapCellPositionFactoryInitVisitor% [jclass "NoGeographicMapCellPositionFactoryInitVisitor"]))
  (NoGeographicMapCellPositionFactoryInitVisitor.jinit_0 this)
  this)



