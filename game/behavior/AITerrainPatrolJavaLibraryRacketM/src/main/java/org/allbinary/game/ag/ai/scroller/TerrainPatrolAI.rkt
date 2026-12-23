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
;; package org.allbinary.game.ag.ai.scroller

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./PacePatrolAI.rkt")
(lazy-require ["../../../../../../org/allbinary/game/terrain/BasicTerrainInfo.rkt" (BasicTerrainInfo.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/game/terrain/TerrainEventCircularStaticPool.rkt" (TerrainEventCircularStaticPool.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/terrain/TerrainEventHandler.rkt" (TerrainEventHandler.jm_getInstance_1)])
(lazy-require ["../../../../../../org/allbinary/game/terrain/TerrainEventListener.rkt" (TerrainEventListener.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./PacePatrolAI.rkt"))

(define TerrainPatrolAI%
  (class PacePatrolAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.scroller.TerrainPatrolAI")
    (field [f_terrainEventListener JR.null])
    (field [f_DOWN JR.null])
    (field [f_CLIFF JR.null])
    (define/override (jm_update_0)
    (let ()
      (let/ec jreturn
        (super jm_update_0)
        (JR.send this jm_changeDirectionIfCliffReached_0))))
    (define/public (jm_changeDirectionIfCliffReached_0)
    (let ([_list JR.null][_size JR.null][_terrainEvent JR.null][_basicTerrainInfo JR.null][_angle JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (JR.send (JR.get-field f_terrainEventListener this) jm_getList_0))
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _terrainEvent (JR.send _list jm_removeAt_1 _index))
            (set! _basicTerrainInfo (JR.send _terrainEvent jm_getBasicTerrainInfo_0))
            (set! _angle (JR.send _basicTerrainInfo jm_getAngle_0))
            (when (eq? _angle (JR.get-field f_DOWN this))
                (begin
                (JR.send this jm_nextDirection_0)
                (when (not (JR.get-field f_isFollowLimitedByTerrain this))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Following Limited" this "onTerrainEvent")
                    (JR.set-field! f_isFollowLimitedByTerrain this #t))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (TerrainPatrolAI.jclassValue) TerrainPatrolAI%)
(JR.registerType "TerrainPatrolAI" TerrainPatrolAI%)

(JR.registerClass! TerrainPatrolAI% PacePatrolAI% #f)

(define (TerrainPatrolAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  (PacePatrolAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
    (set-field! f_terrainEventListener this (TerrainEventListener.jnew_0))
    (set-field! f_DOWN this (JR.get-field f_DOWN (AngleFactory.jm_getInstance_0)))
    (set-field! f_CLIFF this (BasicTerrainInfo.jnew_1 (JR.get-field f_DOWN this)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (TerrainEventHandler.jm_getInstance_1 _ownerLayerInterface) jm_addListener_1 (JR.get-field f_terrainEventListener this))
        (JR.send (JR.get-field f_terrainEventListener this) jm_onTerrainEvent_1 (JR.send (TerrainEventCircularStaticPool.jm_getInstance_0) jm_getNext_1 (JR.get-field f_CLIFF this))))))
(define (TerrainPatrolAI.jnew_3 _hashtable _ownerLayerInterface _gameInput)
  (JR.clinitChain PacePatrolAI%)
  (define this (new TerrainPatrolAI% [jclass "TerrainPatrolAI"]))
  (TerrainPatrolAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  this)



