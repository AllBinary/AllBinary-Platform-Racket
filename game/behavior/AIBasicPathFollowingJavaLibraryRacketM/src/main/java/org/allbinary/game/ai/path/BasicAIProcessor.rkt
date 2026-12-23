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
;; package org.allbinary.game.ai.path

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil.rkt" (GeographicMapDirectionUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/pathfinding/GeographicMapCellPathHistoryInfo.rkt" (GeographicMapCellPathHistoryInfo.jnew_0)])
(lazy-require ["./BasicDirectionAIHelper.rkt" (BasicDirectionAIHelper.jnew_2)])
(provide (all-defined-out))

(define BasicAIProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ai.path.BasicAIProcessor")
    (field [f_name JR.null])
    (field [f_geographicMapCellHistory JR.null])
    (field [f_geographicMapCellPositionBasicArrayList JR.null])
    (field [f_geographicMapCellPathHistoryInfo JR.null])
    (field [f_basicAI JR.null])
    (field [f_geographicMapDirectionUtil JR.null])
    (define/public (jm_setNewPath_2 _geographicMapCellHistory _chosenPathList)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setGeographicMapCellHistory_1 _geographicMapCellHistory)
        (JR.set-field! f_geographicMapCellPositionBasicArrayList this _chosenPathList)
        (JR.send this jm_init_0))))
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapCellPathHistoryInfo this (GeographicMapCellPathHistoryInfo.jnew_0))
        (JR.send (JR.get-field f_geographicMapCellPathHistoryInfo this) jm_setPreviousOnPathGeographicMapCellPosition_1 (JR.send (JR.get-field f_geographicMapCellPositionBasicArrayList this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_geographicMapCellPositionBasicArrayList this) jm_size_0) 1))))
        (JR.send (JR.get-field f_geographicMapCellPathHistoryInfo this) jm_setNextOnPathGeographicMapCellPosition_1 (JR.send (JR.get-field f_geographicMapCellPositionBasicArrayList this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_geographicMapCellPositionBasicArrayList this) jm_size_0) 1))))
        (JR.send this jm_update_0))))
    (define/public (jm_goTowardNextChosenOnPathPosition_1 _currentGeographicMapCellPosition)
    (let ([_keyDirection JR.null][_goToGeographicMapCellPosition JR.null][_geographicMapDirectionData JR.null])
      (let/ec jreturn
        (set! _keyDirection (JR.i32 (- 1)))
        (set! _goToGeographicMapCellPosition (JR.send (JR.get-field f_geographicMapCellPathHistoryInfo this) jm_getNextChosenOnPathGeographicMapCellPosition_0))
        (set! _geographicMapDirectionData (JR.send (JR.get-field f_geographicMapDirectionUtil this) jm_getDirectionFromCellPositionToAdjacentCellPosition_2 _currentGeographicMapCellPosition _goToGeographicMapCellPosition))
        (when (eq? _geographicMapDirectionData (JR.get-field f_NOT_BORDERED_WITH (DirectionFactory.jm_getInstance_0)))
            (begin
            (set! _geographicMapDirectionData (JR.send (JR.get-field f_geographicMapDirectionUtil this) jm_getDirectionFromCellPositionToCellPosition_2 _currentGeographicMapCellPosition _goToGeographicMapCellPosition))))
        (set! _keyDirection (JR.send (JR.get-field f_basicAI this) jm_getAIKeyPressedFromDirection_1 _geographicMapDirectionData))
        (jreturn _keyDirection))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_geographicMapCellPathHistoryInfo this) jm_setNextUnvisitedOnPathGeographicMapCellPosition_1 (JR.send (JR.send this jm_getGeographicMapCellHistory_0) jm_getFirstUnvisited_0))
        (JR.send (JR.get-field f_geographicMapCellPathHistoryInfo this) jm_setNextChosenOnPathGeographicMapCellPosition_1 (JR.send (JR.get-field f_geographicMapCellPathHistoryInfo this) jm_getNextUnvisitedOnPathGeographicMapCellPosition_0)))))
    (define/public (jm_processAI_2 _myManager _currentGeographicMapCellPosition)
    (let ([_keyDirection JR.null])
      (let/ec jreturn
        (set! _keyDirection (JR.i32 (- 1)))
        (if (JR.send (JR.get-field f_geographicMapCellPositionBasicArrayList this) jm_contains_1 _currentGeographicMapCellPosition)
            (begin
            (JR.send this jm_update_0)
            (set! _keyDirection (JR.send this jm_goTowardNextChosenOnPathPosition_1 _currentGeographicMapCellPosition))
            (JR.send (JR.get-field f_geographicMapCellPathHistoryInfo this) jm_setPreviousOnPathGeographicMapCellPosition_1 _currentGeographicMapCellPosition))
            (begin
            (set! _keyDirection (JR.send this jm_goTowardNextChosenOnPathPosition_1 _currentGeographicMapCellPosition))))
        (jreturn _keyDirection))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_getGeographicMapCellPathHistoryInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellPathHistoryInfo this)))))
    (define/public (jm_setGeographicMapCellPathHistoryInfo_1 _geographicMapCellPathHistoryInfo)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapCellPathHistoryInfo this _geographicMapCellPathHistoryInfo))))
    (define/public (jm_getGeographicMapCellHistory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellHistory this)))))
    (define/public (jm_setGeographicMapCellHistory_1 _geographicMapCellHistory)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapCellHistory this _geographicMapCellHistory))))))
(define (BasicAIProcessor.jclassValue) BasicAIProcessor%)
(JR.registerType "BasicAIProcessor" BasicAIProcessor%)

(define (BasicAIProcessor.jinit_6 this _name _geographicMapCellHistory _geographicMapCellPathHistoryInfo _chosenPathList _angleInfo _seed)
    
    
    
    
    
    (set-field! f_geographicMapDirectionUtil this (GeographicMapDirectionUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_geographicMapCellHistory this _geographicMapCellHistory)
        (JR.set-field! f_geographicMapCellPositionBasicArrayList this _chosenPathList)
        (JR.set-field! f_geographicMapCellPathHistoryInfo this _geographicMapCellPathHistoryInfo)
        (JR.send this jm_setName_1 _name)
        (JR.send this jm_setNewPath_2 _geographicMapCellHistory _chosenPathList)
        (JR.set-field! f_basicAI this (BasicDirectionAIHelper.jnew_2 (JR.send this jm_getName_0) _angleInfo)))))
(define (BasicAIProcessor.jnew_6 _name _geographicMapCellHistory _geographicMapCellPathHistoryInfo _chosenPathList _angleInfo _seed)
  (define this (new BasicAIProcessor% [jclass "BasicAIProcessor"]))
  (BasicAIProcessor.jinit_6 this _name _geographicMapCellHistory _geographicMapCellPathHistoryInfo _chosenPathList _angleInfo _seed)
  this)



