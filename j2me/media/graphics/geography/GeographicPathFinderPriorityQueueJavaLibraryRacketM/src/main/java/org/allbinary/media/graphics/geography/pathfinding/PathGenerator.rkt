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
  "../../../../../../allbinary_java.rkt"
  "./PathGeneratorInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PathGeneratorInterface.rkt"))

(define PathGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathGenerator")
    (define/public (jm_init_2 _geographicMapInterface _totalPaths)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getInstanceNoCache_3 _geographicMapInterface _pathFindingInfo _totalPaths)
    (let ([_geographicMapCellPositionBasicArrayList JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionBasicArrayList (JR.send this jm_create_3 _geographicMapInterface _pathFindingInfo _totalPaths))
        (jreturn _geographicMapCellPositionBasicArrayList))))
    (define/public (jm_createList_4 _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_create_3 _geographicMapInterface _pathFindingInfo _totalPaths)
    (let ([_startPathFindingNodeList JR.null][_endPathFindingNodeList JR.null][_geographicPathFinderInterface JR.null][_geographicMapCellPositionBasicArrayList JR.null])
      (let/ec jreturn
        (set! _startPathFindingNodeList (JR.send _pathFindingInfo jm_getStartPathFindingNodeList_0))
        (set! _endPathFindingNodeList (JR.send _pathFindingInfo jm_getEndPathFindingNodeList_0))
        (set! _geographicPathFinderInterface (JR.send _pathFindingInfo jm_getPathFinder_0))
        (set! _geographicMapCellPositionBasicArrayList (JR.send _geographicPathFinderInterface jm_searchTotalPath_3 _startPathFindingNodeList _endPathFindingNodeList _totalPaths))
        (jreturn _geographicMapCellPositionBasicArrayList))))
    (define/public (jm_createN_4 _geographicMapInterface _pathFindingInfo _totalPaths _multipassState)
    (let ([_startPathFindingNodeList JR.null][_endPathFindingNodeList JR.null][_geographicPathFinderInterface JR.null][_geographicMapCellPositionBasicArrayList JR.null])
      (let/ec jreturn
        (set! _startPathFindingNodeList (JR.send _pathFindingInfo jm_getStartPathFindingNodeList_0))
        (set! _endPathFindingNodeList (JR.send _pathFindingInfo jm_getEndPathFindingNodeList_0))
        (set! _geographicPathFinderInterface (JR.send _pathFindingInfo jm_getPathFinder_0))
        (set! _geographicMapCellPositionBasicArrayList (JR.send _geographicPathFinderInterface jm_searchTotalPathN_4 _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState))
        (jreturn _geographicMapCellPositionBasicArrayList))))
    (define/public (jm_isValid_2 _pathList _geographicMapCellHistory)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (PathGenerator.jclassValue) PathGenerator%)
(JR.registerType "PathGenerator" PathGenerator%)

(define PathGenerator.jcell_SINGLETON 'jnone)
(define (PathGenerator.jstatic_SINGLETON)
  (when (eq? PathGenerator.jcell_SINGLETON 'jnone) (set! PathGenerator.jcell_SINGLETON (PathGenerator.jnew_0)))
  PathGenerator.jcell_SINGLETON)
(define (PathGenerator.jsetstatic_SINGLETON value) (set! PathGenerator.jcell_SINGLETON value))

(define (PathGenerator.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PathGenerator.jnew_0)
  (define this (new PathGenerator% [jclass "PathGenerator"]))
  (PathGenerator.jinit_0 this)
  this)

(define (PathGenerator.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PathGenerator.jstatic_SINGLETON)))))



