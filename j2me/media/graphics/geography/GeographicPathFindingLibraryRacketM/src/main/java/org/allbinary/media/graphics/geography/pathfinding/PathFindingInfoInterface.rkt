#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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

(define PathFindingInfoInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfoInterface")
    (define/public (jm_getStartPathFindingNodeList_0)
      (raise (JR.newException "AbstractMethodError" "getStartPathFindingNodeList")))
    (define/public (jm_getEndPathFindingNodeList_0)
      (raise (JR.newException "AbstractMethodError" "getEndPathFindingNodeList")))
    (define/public (jm_getPathFinder_0)
      (raise (JR.newException "AbstractMethodError" "getPathFinder")))))
(define (PathFindingInfoInterface.jclassValue) PathFindingInfoInterface%)
(JR.registerType "PathFindingInfoInterface" PathFindingInfoInterface%)

(define (PathFindingInfoInterface.jinit_0 this)
  (void))
(define (PathFindingInfoInterface.jnew_0)
  (define this (new PathFindingInfoInterface% [jclass "PathFindingInfoInterface"]))
  (PathFindingInfoInterface.jinit_0 this)
  this)



