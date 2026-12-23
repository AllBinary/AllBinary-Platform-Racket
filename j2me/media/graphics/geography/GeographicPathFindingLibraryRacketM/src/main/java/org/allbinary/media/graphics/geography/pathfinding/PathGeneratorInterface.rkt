#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.media.graphics.geography.pathfinding

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PathGeneratorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface")
    (define/public (jm_createList_4 _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths)
      (raise (JR.newException "AbstractMethodError" "createList")))))
(define (PathGeneratorInterface.jclassValue) PathGeneratorInterface%)
(JR.registerType "PathGeneratorInterface" PathGeneratorInterface%)

(define (PathGeneratorInterface.jinit_0 this)
  (void))
(define (PathGeneratorInterface.jnew_0)
  (define this (new PathGeneratorInterface% [jclass "PathGeneratorInterface"]))
  (PathGeneratorInterface.jinit_0 this)
  this)



