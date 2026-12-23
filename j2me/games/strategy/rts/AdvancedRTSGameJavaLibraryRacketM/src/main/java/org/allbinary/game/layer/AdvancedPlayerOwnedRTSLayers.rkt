#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./PlayerOwnedRTSLayers.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./PlayerOwnedRTSLayers.rkt"))

(define AdvancedPlayerOwnedRTSLayers%
  (class PlayerOwnedRTSLayers%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers")
    (field [f_unitsList JR.null])
    (field [f_waypointsList JR.null])
    (field [f_buildingList JR.null])
    (field [f_baseList JR.null])
    (field [f_garrisonList JR.null])
    (field [f_houseList JR.null])
    (field [f_labList JR.null])
    (field [f_factoryList JR.null])
    (define/public (jm_addUnit_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_unitsList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_add_1 _rtsLayer))))
    (define/public (jm_addWaypoint_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_waypointsList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_add_1 _rtsLayer))))
    (define/public (jm_addBase_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_baseList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_buildingList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_add_1 _rtsLayer))))
    (define/public (jm_addGarrison_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_garrisonList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_buildingList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_add_1 _rtsLayer))))
    (define/public (jm_addHouse_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_houseList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_buildingList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_add_1 _rtsLayer))))
    (define/public (jm_addLab_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_labList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_buildingList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_add_1 _rtsLayer))))
    (define/public (jm_addFactory_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_factoryList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_buildingList this) jm_add_1 _rtsLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_add_1 _rtsLayer))))
    (define/public (jm_removeUnit_1 _gameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_unitsList this) jm_remove_1 _gameLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_remove_1 _gameLayer))))
    (define/public (jm_removeWaypoint_1 _gameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_waypointsList this) jm_remove_1 _gameLayer)
        (JR.send (JR.get-field f_rtsLayerList this) jm_remove_1 _gameLayer))))
    (define/public (jm_getUnitsList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_unitsList this)))))
    (define/public (jm_getWaypointsList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointsList this)))))
    (define/public (jm_getBaseList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_baseList this)))))
    (define/public (jm_getGarrisonList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_garrisonList this)))))
    (define/public (jm_getHouseList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_houseList this)))))
    (define/public (jm_getLabList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_labList this)))))
    (define/public (jm_getFactoryList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_factoryList this)))))
    (define/public (jm_getTotalBuildings_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (JR.send (JR.get-field f_baseList this) jm_size_0) (JR.send (JR.get-field f_garrisonList this) jm_size_0))) (JR.send (JR.get-field f_houseList this) jm_size_0))) (JR.send (JR.get-field f_labList this) jm_size_0))) (JR.send (JR.get-field f_factoryList this) jm_size_0)))))))
    (define/public (jm_removeBuilding_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_buildingList this) jm_add_1 _layerInterface)
        (if (JR.send (JR.send this jm_getBaseList_0) jm_remove_1 _layerInterface)
            (begin
            (JR.send (JR.get-field f_rtsLayerList this) jm_remove_1 _layerInterface))
            (if (JR.send (JR.send this jm_getFactoryList_0) jm_remove_1 _layerInterface)
            (begin
            (JR.send (JR.get-field f_rtsLayerList this) jm_remove_1 _layerInterface))
            (if (JR.send (JR.send this jm_getGarrisonList_0) jm_remove_1 _layerInterface)
            (begin
            (JR.send (JR.get-field f_rtsLayerList this) jm_remove_1 _layerInterface))
            (if (JR.send (JR.send this jm_getLabList_0) jm_remove_1 _layerInterface)
            (begin
            (JR.send (JR.get-field f_rtsLayerList this) jm_remove_1 _layerInterface))
            (when (JR.send (JR.send this jm_getHouseList_0) jm_remove_1 _layerInterface)
            (begin
            (JR.send (JR.get-field f_rtsLayerList this) jm_remove_1 _layerInterface))))))))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (JR.send _stringBuffer jm_append_1 " Bases: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.send this jm_getBaseList_0) jm_size_0))
        (JR.send _stringBuffer jm_append_1 " Factory: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.send this jm_getFactoryList_0) jm_size_0))
        (JR.send _stringBuffer jm_append_1 " Garrison: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.send this jm_getGarrisonList_0) jm_size_0))
        (JR.send _stringBuffer jm_append_1 " Labs: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.send this jm_getLabList_0) jm_size_0))
        (JR.send _stringBuffer jm_append_1 " Houses: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.send this jm_getHouseList_0) jm_size_0))
        (JR.send _stringBuffer jm_append_1 " Waypoints: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.send this jm_getWaypointsList_0) jm_size_0))
        (JR.send _stringBuffer jm_append_1 " Units: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.send this jm_getUnitsList_0) jm_size_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getBuildingList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_buildingList this)))))))
(define (AdvancedPlayerOwnedRTSLayers.jclassValue) AdvancedPlayerOwnedRTSLayers%)
(JR.registerType "AdvancedPlayerOwnedRTSLayers" AdvancedPlayerOwnedRTSLayers%)

(JR.registerClass! AdvancedPlayerOwnedRTSLayers% PlayerOwnedRTSLayers% #f)

(define (AdvancedPlayerOwnedRTSLayers.jinit_0 this)
  (PlayerOwnedRTSLayers.jinit_0 this)
    (set-field! f_unitsList this (BasicArrayListD.jnew_0))
    (set-field! f_waypointsList this (BasicArrayListD.jnew_0))
    (set-field! f_buildingList this (BasicArrayListD.jnew_0))
    (set-field! f_baseList this (BasicArrayListD.jnew_0))
    (set-field! f_garrisonList this (BasicArrayListD.jnew_0))
    (set-field! f_houseList this (BasicArrayListD.jnew_0))
    (set-field! f_labList this (BasicArrayListD.jnew_0))
    (set-field! f_factoryList this (BasicArrayListD.jnew_0))
  (void))
(define (AdvancedPlayerOwnedRTSLayers.jnew_0)
  (JR.clinitChain PlayerOwnedRTSLayers%)
  (define this (new AdvancedPlayerOwnedRTSLayers% [jclass "AdvancedPlayerOwnedRTSLayers"]))
  (AdvancedPlayerOwnedRTSLayers.jinit_0 this)
  this)



