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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt" (GeographicMapCellTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.rkt" (PathFindingNode.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./RaceTrackRoadsGeographicMapCellHistoryFactory.rkt" (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define BasePathFindingInfoFactory%
  (class JObject%
    (super-new)
    (field [f_logUtil JR.null])
    (define/public (jm_init_3 _geographicMapInterface _pathFindingInfo _mapArray)
    (let ([_raceTrackGeographicMapCellTypeFactory JR.null][_row JR.null][_column JR.null][_cellTypeId JR.null][_geographicCellType JR.null][_geographicMapCellTypeFactory JR.null][_commonSeps JR.null])
      (let/ec jreturn
        (void)
        (JR.className (send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0)))))
    (define/public (jm_addStartPathFindingNode_2 _pathFindingInfo _startGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (send _pathFindingInfo jm_addStartPathFindingNode_1 (PathFindingNode.jnew_2 (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)) _startGeographicMapCellPosition)))))
    (define/public (jm_addEndPathFindingNode_2 _pathFindingInfo _endGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (send _pathFindingInfo jm_addEndPathFindingNode_1 (PathFindingNode.jnew_2 (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)) _endGeographicMapCellPosition)))))
    (define/public (jm_getInstancePathFindingInfo_2 _geographicMapInterface _graphArray)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (BasePathFindingInfoFactory.jclassValue) BasePathFindingInfoFactory%)

(define (BasePathFindingInfoFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (BasePathFindingInfoFactory.jnew_0)
  (define this (new BasePathFindingInfoFactory% [jclass "BasePathFindingInfoFactory"]))
  (BasePathFindingInfoFactory.jinit_0 this)
  this)

(define BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor%
  (class JObject%
    (super-new)
    (field [f_startLineId 0])
    (field [f_finishLineId 0])
    (field [f_pathFindingInfoFactory JR.null])
    (field [f_geographicMapInterface JR.null])
    (field [f_pathFindingInfo JR.null])
    (field [f_mapArray JR.null])
    (define/public (jm_visit_2 _tiledLayer _cellPosition)
    (let ([_row JR.null][_column JR.null][_cellTypeId JR.null][_geographicCellType JR.null][_raceTrackGeographicMapCellTypeFactory JR.null][_geographicMapCellTypeFactory JR.null][_commonSeps JR.null])
      (let/ec jreturn
                (set! _row (send _cellPosition jm_getRow_0))
                (set! _column (send _cellPosition jm_getColumn_0))
                (with-handlers ([(lambda (jerror) #t) (lambda (_e)
                    (set! _commonSeps (CommonSeps.jm_getInstance_0))
                    (JR.className (get-field f_logUtil (get-field f_pathFindingInfoFactory this)))
                    (raise _e))])
                    (set! _cellTypeId (vector-ref (vector-ref (get-field f_mapArray this) _row) _column))
                    (set! _geographicCellType (send (get-field f_geographicMapInterface this) jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId))
                    (when (= _geographicCellType (get-field f_startLineId this))
                        (begin
                        (send (get-field f_pathFindingInfoFactory this) jm_addStartPathFindingNode_2 (get-field f_pathFindingInfo this) _cellPosition)))
                    (when (= _geographicCellType (get-field f_finishLineId this))
                        (begin
                        (if (= _geographicCellType (get-field f_startLineId this))
                            (begin
                            (send (get-field f_pathFindingInfoFactory this) jm_addEndPathFindingNode_2 (get-field f_pathFindingInfo this) (JR.className (send (get-field f_geographicMapInterface this) jm_getGeographicMapCellPositionFactoryInterface_0))))
                            (begin
                            (send (get-field f_pathFindingInfoFactory this) jm_addEndPathFindingNode_2 (get-field f_pathFindingInfo this) _cellPosition)))))
                    (set! _raceTrackGeographicMapCellTypeFactory (send (get-field f_geographicMapInterface this) jm_getGeographicMapCellTypeFactory_0))
                    (set! _geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
                    (if (send _raceTrackGeographicMapCellTypeFactory jm_isPath_1 (send _geographicMapCellTypeFactory jm_get_1 _geographicCellType))
                        (begin
                        (send (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) jm_track_1 _cellPosition))
                        (begin
                        (void)))))))))
(define (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclassValue) BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor%)

(define (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 this _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
            
            
            
            
            
            
    (let ([_raceTrackGeographicMapCellTypeFactory JR.null])
      (let/ec jreturn
                (set-field! f_pathFindingInfoFactory this _pathFindingInfoFactory)
                (set-field! f_geographicMapInterface this _geographicMapInterface)
                (set-field! f_pathFindingInfo this _pathFindingInfo)
                (set-field! f_mapArray this _mapArray)
                (set! _raceTrackGeographicMapCellTypeFactory (send _geographicMapInterface jm_getGeographicMapCellTypeFactory_0))
                (set-field! f_startLineId this (send _raceTrackGeographicMapCellTypeFactory jm_getStartType_0))
                (set-field! f_finishLineId this (send _raceTrackGeographicMapCellTypeFactory jm_getEndType_0)))))
(define (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4 _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
  (define this (new BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor% [jclass "BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor"]))
  (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 this _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
  this)




