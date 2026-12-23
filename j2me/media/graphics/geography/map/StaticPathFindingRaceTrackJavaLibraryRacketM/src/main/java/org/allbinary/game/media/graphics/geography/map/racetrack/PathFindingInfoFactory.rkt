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
;; package org.allbinary.game.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory.rkt")
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.rkt" (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.rkt" (PathFindingInfo.jnew_3)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase.rkt" (PathFindingNodeCostInfoFactoryBase.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory.rkt"))

(define PathFindingInfoFactory%
  (class BasePathFindingInfoFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory")
    (define/override (jm_getInstancePathFindingInfo_2 _geographicMapInterface _graphArray)
    (let ([_commonStrings JR.null][_pathFindingInfo JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings))
        (set! _pathFindingInfo (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactoryBase.jnew_0) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (JR.send (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) jm_init_0)
        (JR.send this jm_init_3 _geographicMapInterface _pathFindingInfo _graphArray)
        (jreturn _pathFindingInfo))))))
(define (PathFindingInfoFactory.jclassValue) PathFindingInfoFactory%)
(JR.registerType "PathFindingInfoFactory" PathFindingInfoFactory%)

(JR.registerClass! PathFindingInfoFactory% BasePathFindingInfoFactory% #f)

(define PathFindingInfoFactory.jcell_instance 'jnone)
(define (PathFindingInfoFactory.jstatic_instance)
  (JR.clinitChain BasePathFindingInfoFactory%)
  (when (eq? PathFindingInfoFactory.jcell_instance 'jnone) (set! PathFindingInfoFactory.jcell_instance (PathFindingInfoFactory.jnew_0)))
  PathFindingInfoFactory.jcell_instance)
(define (PathFindingInfoFactory.jsetstatic_instance value)
  (JR.clinitChain BasePathFindingInfoFactory%) (set! PathFindingInfoFactory.jcell_instance value))

(define (PathFindingInfoFactory.jinit_0 this)
  (BasePathFindingInfoFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PathFindingInfoFactory.jnew_0)
  (JR.clinitChain BasePathFindingInfoFactory%)
  (define this (new PathFindingInfoFactory% [jclass "PathFindingInfoFactory"]))
  (PathFindingInfoFactory.jinit_0 this)
  this)

(define (PathFindingInfoFactory.jm_getInstance_0)
  (JR.clinitChain BasePathFindingInfoFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (PathFindingInfoFactory.jstatic_instance)))))



