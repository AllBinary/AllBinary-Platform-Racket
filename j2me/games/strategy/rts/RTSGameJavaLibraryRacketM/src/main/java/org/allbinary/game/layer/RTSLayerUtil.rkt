#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/game/identification/GroupCommonFactory.rkt" (GroupCommonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GameInfo.rkt" (GameInfo.jstatic_NONE)])
(lazy-require ["../../../../org/allbinary/game/combat/weapon/WeaponProperties.rkt" (WeaponProperties.jnew_5)])
(lazy-require ["../../../../org/allbinary/game/identification/BasicGroupFactory.rkt" (BasicGroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./FakeLayerManager.rkt" (FakeLayerManager.jnew_1)])
(lazy-require ["./AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jstatic_ID)])
(provide (all-defined-out))

(define RTSLayerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayerUtil")
    (field [f_logUtil JR.null])
    (field [f_groupCommonFactory JR.null])
    (field [f_MAX_RELOAD_TIME 0])
    (define/public (jm_createWeaponProperties_3 _weaponProperties _currentLevel _lastLevel)
    (let ([_reloadTime JR.null][_newWeaponProperties JR.null])
      (let/ec jreturn
        (set! _reloadTime (JR.send _weaponProperties jm_getReloadTime_0))
        (if (> _lastLevel _currentLevel)
            (begin
            (set! _reloadTime (JR.i64 (+ _reloadTime 50))))
            (when (< _lastLevel _currentLevel)
            (begin
            (set! _reloadTime (JR.i64 (- _reloadTime 50))))))
        (set! _newWeaponProperties (WeaponProperties.jnew_5 _reloadTime (JR.send _weaponProperties jm_getTargetingTime_0) (JR.send (JR.send _weaponProperties jm_getSpeed_0) jm_getUnscaled_0) (JR.i32 (* (JR.idiv (JR.send _weaponProperties jm_getDamage_0) _lastLevel) _currentLevel)) (JR.send _weaponProperties jm_getDissipation_0)))
        (jreturn _newWeaponProperties))))
    (define/public (jm_downgrade_1 _rtsLayer)
    (let ([_partInterfaceArray JR.null][_size JR.null][_partInterface JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send _rtsLayer jm_setLevel_1 (JR.i32 (- (JR.send _rtsLayer jm_getLevel_0) 1)))
        (set! _partInterfaceArray (JR.send _rtsLayer jm_getPartInterfaceArray_0))
        (set! _size (JR.length _partInterfaceArray))
        (set! _partInterface JR.null)
        (begin
            (set! _index _size)
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _partInterface (vector-ref _partInterfaceArray _index))
            (JR.send _partInterface jm_setWeaponProperties_1 (JR.send this jm_createWeaponProperties_3 (JR.send _partInterface jm_getWeaponProperties_0) (JR.send _rtsLayer jm_getLevel_0) (JR.i32 (+ (JR.send _rtsLayer jm_getLevel_0) 1))))) (jloop)))))
        (JR.send _rtsLayer jm_select_0))))
    (define/public (jm_upgrade_1 _rtsLayer)
    (let ([_partInterfaceArray JR.null][_size JR.null][_partInterface JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send _rtsLayer jm_setLevel_1 (JR.i32 (+ (JR.send _rtsLayer jm_getLevel_0) 1)))
        (set! _partInterfaceArray (JR.send _rtsLayer jm_getPartInterfaceArray_0))
        (set! _size (JR.length _partInterfaceArray))
        (set! _partInterface JR.null)
        (begin
            (set! _index _size)
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _partInterface (vector-ref _partInterfaceArray _index))
            (JR.send _partInterface jm_setWeaponProperties_1 (JR.send this jm_createWeaponProperties_3 (JR.send _partInterface jm_getWeaponProperties_0) (JR.send _rtsLayer jm_getLevel_0) (JR.i32 (- (JR.send _rtsLayer jm_getLevel_0) 1))))) (jloop)))))
        (JR.send _rtsLayer jm_select_0))))
    (define/public (jm_getCostExponential_1 _cost)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.i64 (* (JR.i64 (* _cost _cost)) _cost)) (JR.i64 (* _cost 1000)))))))
    (define/public (jm_getWeaponPropertiesCost_1 _weaponProperties)
    (let ([_cost JR.null])
      (let/ec jreturn
        (set! _cost (JR.i64 (+ (JR.i32 (+ (JR.send _weaponProperties jm_getDamage_0) (JR.send _weaponProperties jm_getRange_0))) (arithmetic-shift (JR.ldiv (JR.get-field f_MAX_RELOAD_TIME this) (JR.send _weaponProperties jm_getReloadTime_0)) (- (bitwise-and 1 63))))))
        (set! _cost (JR.send this jm_getCostExponential_1 _cost))
        (jreturn (JR.castIntegral 'INT _cost)))))
    (define/public (jm_getCost_1 _rtsLayer)
    (let ([_total JR.null][_partInterfaceArray JR.null][_size JR.null][_partInterface JR.null][_weaponProperties JR.null][_index JR.null])
      (let/ec jreturn
        (set! _total 0)
        (set! _partInterfaceArray (JR.send _rtsLayer jm_getPartInterfaceArray_0))
        (set! _size (JR.length _partInterfaceArray))
        (set! _partInterface JR.null)
        (set! _weaponProperties JR.null)
        (begin
            (set! _index (JR.i32 (- _size 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _partInterface (vector-ref _partInterfaceArray _index))
            (set! _weaponProperties (JR.send _partInterface jm_getWeaponProperties_0))
            (set! _total (JR.i32 (+ _total (JR.send this jm_getWeaponPropertiesCost_1 _weaponProperties)))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn _total))))
    (define/public (jm_getDowngradeCost_1 _rtsLayer)
    (let ([_partInterfaceArray JR.null][_size JR.null][_downgradeCost JR.null][_partInterface JR.null][_weaponProperties JR.null][_downgradeWeaponCost JR.null][_currentWeaponCost JR.null][_index JR.null])
      (let/ec jreturn
        (set! _partInterfaceArray (JR.send _rtsLayer jm_getPartInterfaceArray_0))
        (set! _size (JR.length _partInterfaceArray))
        (set! _downgradeCost 0)
        (set! _partInterface JR.null)
        (set! _weaponProperties JR.null)
        (set! _downgradeWeaponCost 0)
        (set! _currentWeaponCost 0)
        (begin
            (set! _index (JR.i32 (- _size 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _partInterface (vector-ref _partInterfaceArray _index))
            (set! _weaponProperties (JR.send _partInterface jm_getWeaponProperties_0))
            (set! _downgradeWeaponCost (JR.send this jm_getWeaponPropertiesCost_1 (JR.send this jm_createWeaponProperties_3 _weaponProperties (JR.i32 (- (JR.send _rtsLayer jm_getLevel_0) 1)) (JR.send _rtsLayer jm_getLevel_0))))
            (set! _currentWeaponCost (JR.send this jm_getWeaponPropertiesCost_1 _weaponProperties))
            (set! _downgradeCost (JR.i32 (+ _downgradeCost (JR.i32 (- _currentWeaponCost _downgradeWeaponCost))))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (set! _downgradeCost (JR.idiv (JR.i32 (* _downgradeCost 9)) 10))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Total Cost: ") jm_appendint_1 _downgradeCost) jm_toString_0) this "getDowngradeCost")
        (jreturn _downgradeCost))))
    (define/public (jm_getUpgradeCost_1 _rtsLayer)
    (let ([_upgradeCost JR.null][_partInterfaceArray JR.null][_size JR.null][_partInterface JR.null][_weaponProperties JR.null][_upgradedWeaponCost JR.null][_currentWeaponCost JR.null][_index JR.null])
      (let/ec jreturn
        (set! _upgradeCost 0)
        (set! _partInterfaceArray (JR.send _rtsLayer jm_getPartInterfaceArray_0))
        (set! _size (JR.length _partInterfaceArray))
        (set! _partInterface JR.null)
        (set! _weaponProperties JR.null)
        (set! _upgradedWeaponCost 0)
        (set! _currentWeaponCost 0)
        (begin
            (set! _index (JR.i32 (- _size 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _partInterface (vector-ref _partInterfaceArray _index))
            (set! _weaponProperties (JR.send _partInterface jm_getWeaponProperties_0))
            (set! _upgradedWeaponCost (JR.send this jm_getWeaponPropertiesCost_1 (JR.send this jm_createWeaponProperties_3 _weaponProperties (JR.i32 (+ (JR.send _rtsLayer jm_getLevel_0) 1)) (JR.send _rtsLayer jm_getLevel_0))))
            (set! _currentWeaponCost (JR.send this jm_getWeaponPropertiesCost_1 _weaponProperties))
            (set! _upgradeCost (JR.i32 (+ _upgradeCost (JR.i32 (- _upgradedWeaponCost _currentWeaponCost))))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Total Cost: ") jm_appendint_1 _upgradeCost) jm_toString_0) this "getUpgradeCost")
        (jreturn _upgradeCost))))
    (define/public (jm_destroyAndClear_1 _list)
    (let ([_rtsLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _rtsLayer JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _rtsLayer (JR.send _list jm_get_1 _index))
            (JR.send _rtsLayer jm_setDestroyed_1 #t))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (JR.send _list jm_clear_0))))
    (define/public (jm_createFakeRTSLayerHashtable_1 _baseRaceTrackGeographicMap)
    (let ([_hashtable JR.null][_layerManager JR.null])
      (let/ec jreturn
        (set! _hashtable (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
        (set! _layerManager (FakeLayerManager.jnew_1 (GameInfo.jstatic_NONE)))
        (JR.send _layerManager jm_setGeographicMapInterface_1 (vector _baseRaceTrackGeographicMap))
        (JR.send _hashtable jm_put_2 (AllBinaryGameLayerManager.jstatic_ID) _layerManager)
        (JR.send _hashtable jm_put_2 (JR.get-field f_NAME (DirectionFactory.jm_getInstance_0)) (JR.get-field f_LEFT (DirectionFactory.jm_getInstance_0)))
        (JR.send _hashtable jm_put_2 (JR.get-field f_ID (JR.get-field f_groupCommonFactory this)) (JR.get-field f_NONE_ARRAY (BasicGroupFactory.jm_getInstance_0)))
        (jreturn _hashtable))))))
(define (RTSLayerUtil.jclassValue) RTSLayerUtil%)
(JR.registerType "RTSLayerUtil" RTSLayerUtil%)

(define RTSLayerUtil.jcell_instance 'jnone)
(define (RTSLayerUtil.jstatic_instance)
  (when (eq? RTSLayerUtil.jcell_instance 'jnone) (set! RTSLayerUtil.jcell_instance (RTSLayerUtil.jnew_0)))
  RTSLayerUtil.jcell_instance)
(define (RTSLayerUtil.jsetstatic_instance value) (set! RTSLayerUtil.jcell_instance value))

(define (RTSLayerUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_groupCommonFactory this (GroupCommonFactory.jm_getInstance_0))
    (set-field! f_MAX_RELOAD_TIME this (JR.ldiv (JR.castIntegral 'LONG (Integer.jstatic_MAX_VALUE)) 100000))
  (void))
(define (RTSLayerUtil.jnew_0)
  (define this (new RTSLayerUtil% [jclass "RTSLayerUtil"]))
  (RTSLayerUtil.jinit_0 this)
  this)

(define (RTSLayerUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RTSLayerUtil.jstatic_instance)))))



