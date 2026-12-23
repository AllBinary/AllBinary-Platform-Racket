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
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_init_3 _geographicMapInterface _pathFindingInfo _mapArray)
    (let ([_raceTrackGeographicMapCellTypeFactory JR.null][_row JR.null][_column JR.null][_cellTypeId JR.null][_geographicCellType JR.null][_geographicMapCellTypeFactory JR.null][_commonSeps JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0) jm_visit_1 (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4 this this _geographicMapInterface _pathFindingInfo _mapArray)))))
    (define/public (jm_addStartPathFindingNode_2 _pathFindingInfo _startGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.send _pathFindingInfo jm_addStartPathFindingNode_1 (PathFindingNode.jnew_2 (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)) _startGeographicMapCellPosition)))))
    (define/public (jm_addEndPathFindingNode_2 _pathFindingInfo _endGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.send _pathFindingInfo jm_addEndPathFindingNode_1 (PathFindingNode.jnew_2 (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)) _endGeographicMapCellPosition)))))
    (define/public (jm_getInstancePathFindingInfo_2 _geographicMapInterface _graphArray)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (BasePathFindingInfoFactory.jclassValue) BasePathFindingInfoFactory%)
(JR.registerType "BasePathFindingInfoFactory" BasePathFindingInfoFactory%)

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
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor")
    (field [f_startLineId 0])
    (field [f_finishLineId 0])
    (field [f_pathFindingInfoFactory JR.null])
    (field [f_geographicMapInterface JR.null])
    (field [f_pathFindingInfo JR.null])
    (field [f_mapArray JR.null])
    (field [f_jlocalOuter JR.null])
    (define/public (jm_visit_2 _tiledLayer _cellPosition)
    (let ([_row JR.null][_column JR.null][_cellTypeId JR.null][_geographicCellType JR.null][_raceTrackGeographicMapCellTypeFactory JR.null][_geographicMapCellTypeFactory JR.null][_commonSeps JR.null])
      (let/ec jreturn
                (set! _row (JR.send _cellPosition jm_getRow_0))
                (set! _column (JR.send _cellPosition jm_getColumn_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (set! _commonSeps (CommonSeps.jm_getInstance_0))
                    (JR.send (JR.get-field f_logUtil (JR.get-field f_pathFindingInfoFactory this)) jm_put_4 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_BRACKET_OPEN _commonSeps)) jm_appendint_1 _row) jm_append_1 (JR.get-field f_BRACKET_CLOSE _commonSeps)) jm_append_1 (JR.get-field f_BRACKET_OPEN _commonSeps)) jm_appendint_1 _column) jm_append_1 "] in [") jm_appendint_1 (JR.length (JR.get-field f_mapArray this))) jm_append_1 (JR.get-field f_BRACKET_CLOSE _commonSeps)) jm_append_1 (JR.get-field f_BRACKET_OPEN _commonSeps)) jm_appendint_1 (JR.length (vector-ref (JR.get-field f_mapArray this) 0))) jm_append_1 (JR.get-field f_BRACKET_CLOSE _commonSeps)) jm_toString_0) this "visit" _e)
                    (raise _e)))])
                    (set! _cellTypeId (vector-ref (vector-ref (JR.get-field f_mapArray this) _row) _column))
                    (set! _geographicCellType (JR.send (JR.get-field f_geographicMapInterface this) jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId))
                    (when (= _geographicCellType (JR.get-field f_startLineId this))
                        (begin
                        (JR.send (JR.get-field f_pathFindingInfoFactory this) jm_addStartPathFindingNode_2 (JR.get-field f_pathFindingInfo this) _cellPosition)))
                    (when (= _geographicCellType (JR.get-field f_finishLineId this))
                        (begin
                        (if (= _geographicCellType (JR.get-field f_startLineId this))
                            (begin
                            (JR.send (JR.get-field f_pathFindingInfoFactory this) jm_addEndPathFindingNode_2 (JR.get-field f_pathFindingInfo this) (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getGeographicMapCellPositionFactoryInterface_0) jm_getInstance_7 (JR.get-field f_geographicMapInterface this) (JR.send _cellPosition jm_getColumn_0) (JR.send _cellPosition jm_getRow_0) (JR.send _tiledLayer jm_getColumns_0) (JR.send _tiledLayer jm_getRows_0) (JR.send _tiledLayer jm_getCellWidth_0) (JR.send _tiledLayer jm_getCellHeight_0))))
                            (begin
                            (JR.send (JR.get-field f_pathFindingInfoFactory this) jm_addEndPathFindingNode_2 (JR.get-field f_pathFindingInfo this) _cellPosition)))))
                    (set! _raceTrackGeographicMapCellTypeFactory (JR.send (JR.get-field f_geographicMapInterface this) jm_getGeographicMapCellTypeFactory_0))
                    (set! _geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
                    (if (JR.send _raceTrackGeographicMapCellTypeFactory jm_isPath_1 (JR.send _geographicMapCellTypeFactory jm_get_1 _geographicCellType))
                        (begin
                        (JR.send (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) jm_track_1 _cellPosition))
                        (begin
                        (void)))))))))
(define (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclassValue) BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor%)
(JR.registerType "BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor" BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor%)

(define (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 this _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
            
            
            
            
            
            
    (let ([_raceTrackGeographicMapCellTypeFactory JR.null])
      (let/ec jreturn
                (JR.set-field! f_pathFindingInfoFactory this _pathFindingInfoFactory)
                (JR.set-field! f_geographicMapInterface this _geographicMapInterface)
                (JR.set-field! f_pathFindingInfo this _pathFindingInfo)
                (JR.set-field! f_mapArray this _mapArray)
                (set! _raceTrackGeographicMapCellTypeFactory (JR.send _geographicMapInterface jm_getGeographicMapCellTypeFactory_0))
                (JR.set-field! f_startLineId this (JR.send _raceTrackGeographicMapCellTypeFactory jm_getStartType_0))
                (JR.set-field! f_finishLineId this (JR.send _raceTrackGeographicMapCellTypeFactory jm_getEndType_0)))))
(define (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4 jlocalOuter _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
  (define this (new BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor% [jclass "BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor"]))
  (set-field! f_jlocalOuter this jlocalOuter)
  (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 this _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
  this)




