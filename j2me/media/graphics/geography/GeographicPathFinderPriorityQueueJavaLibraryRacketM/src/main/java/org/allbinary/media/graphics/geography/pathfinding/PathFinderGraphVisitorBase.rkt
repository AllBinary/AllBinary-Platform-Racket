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

;1.4.2
(define PathFinderGraphVisitorBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase")
    (define/public (jm_visit_3 _graph _startPathFindingNodeList _endPathFindingNodeList)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_fixPath_3 _startPathFindingNodeList _endPathFindingNodeList _pathList)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isValid_1 _graphPath)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getInvalidReason_1 _graphPath)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (PathFinderGraphVisitorBase.jclassValue) PathFinderGraphVisitorBase%)
(JR.registerType "PathFinderGraphVisitorBase" PathFinderGraphVisitorBase%)

(define (PathFinderGraphVisitorBase.jinit_0 this)
  (void))
(define (PathFinderGraphVisitorBase.jnew_0)
  (define this (new PathFinderGraphVisitorBase% [jclass "PathFinderGraphVisitorBase"]))
  (PathFinderGraphVisitorBase.jinit_0 this)
  this)



