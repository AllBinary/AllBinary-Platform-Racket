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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./PlayerGameInput.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_NUM1 Canvas.jstatic_KEY_NUM3)])
(lazy-require ["../../../../org/allbinary/game/layer/RTSGameStrings.rkt" (RTSGameStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/DowngradeSound.rkt" (DowngradeSound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/UpgradeSound.rkt" (UpgradeSound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/InputFeatureFactory.rkt" (InputFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/GameKeyEvent.rkt" (GameKeyEvent.jstatic_NONE)])
(lazy-require ["../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent.rkt" (GameNotificationEvent.jnew_5)])
(lazy-require ["../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(lazy-require ["./InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["./SelectedRTSLayersPlayerUpgradeGameInputProcessor.rkt" (SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew_1)])
(lazy-require ["./SelectedRTSLayersPlayerDowngradeGameInputProcessor.rkt" (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1)])
(lazy-require ["./GameInputProcessorUtil.rkt" (GameInputProcessorUtil.jm_init_1)])
(provide (all-defined-out))
(provide (all-from-out "./PlayerGameInput.rkt"))

(define SelectedRTSLayersPlayerGameInput%
  (class PlayerGameInput%
    (super-new)
    (field [f_inputProcessorArray JR.null])
    (field [f_list JR.null])
    (field [f_isSingleKeyProcessing #f])
    (field [f_selectedRTSLayersList JR.null])
    (field [f_preSelectedRTSLayersList JR.null])
    (field [f_paintSelectedRTSLayersList JR.null])
    (field [f_rtsPlayerLayerInterface JR.null])
    (field [f_selectRTSLayerVisitorInterface JR.null])
    (field [f_upgradeGameNotificationEvent JR.null])
    (field [f_noMoneyGameNotificationEvent JR.null])
    (field [f_downgradeGameNotificationEvent JR.null])
    (define/public (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (send (get-field f_upgradeGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0))
        (send (get-field f_noMoneyGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0))
        (send (get-field f_downgradeGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0)))))
    (define/public (jm_isSelected_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (if (send (get-field f_selectedRTSLayersList this) jm_contains_1 _rtsLayer)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_upgrade_0)
    (let ([_anyChanged JR.null][_rtsLayer JR.null][_capital JR.null][_upgradeCost JR.null][_index JR.null][_rtsPlayerGameInput JR.null])
      (let/ec jreturn
        (set! _anyChanged #f)
        (begin
            (set! _index (JR.i32 (- (send (get-field f_selectedRTSLayersList this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _rtsLayer (send (get-field f_selectedRTSLayersList this) jm_get_1 _index))
            (when (send _rtsLayer jm_isUpgradeable_0)
                (begin
                (set! _capital (send (get-field f_rtsPlayerLayerInterface this) jm_getCapital_0))
                (set! _upgradeCost (send _rtsLayer jm_getUpgradeCost_0))
                (if (<= _upgradeCost (send _capital jm_getTotalMoney_0))
                    (begin
                    (set! _anyChanged #t)
                    (send (get-field f_rtsPlayerLayerInterface this) jm_add_1 (UpgradeSound.jm_getInstance_0))
                    (send _rtsLayer jm_upgrade_0)
                    (send _capital jm_removeMoney_1 _upgradeCost)
                    (when (not (send (get-field f_rtsPlayerLayerInterface this) jm_implmentsArtificialIntelligenceCompositeInterface_0))
                        (begin
                        (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_upgradeGameNotificationEvent this)))))
                    (begin
                    (send (get-field f_rtsPlayerLayerInterface this) jm_add_1 (ErrorSound.jm_getInstance_0))
                    (when (not (send (get-field f_rtsPlayerLayerInterface this) jm_implmentsArtificialIntelligenceCompositeInterface_0))
                        (begin
                        (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_noMoneyGameNotificationEvent this)))))))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (when _anyChanged
            (begin
            (set! _rtsPlayerGameInput (send (get-field f_rtsPlayerLayerInterface this) jm_getPlayerGameInput_0))
            (send _rtsPlayerGameInput jm_updatePaintable_0))))))
    (define/public (jm_downgrade_0)
    (let ([_anyChanged JR.null][_rtsLayer JR.null][_downgradeCost JR.null][_capital JR.null][_index JR.null][_rtsPlayerGameInput JR.null])
      (let/ec jreturn
        (set! _anyChanged #f)
        (begin
            (set! _index (send (get-field f_selectedRTSLayersList this) jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _rtsLayer (send (get-field f_selectedRTSLayersList this) jm_get_1 _index))
            (when (send _rtsLayer jm_isDowngradeable_0)
                (begin
                (set! _anyChanged #t)
                (send (get-field f_rtsPlayerLayerInterface this) jm_add_1 (DowngradeSound.jm_getInstance_0))
                (set! _downgradeCost (send _rtsLayer jm_getDowngradeCost_0))
                (send _rtsLayer jm_downgrade_0)
                (set! _capital (send (get-field f_rtsPlayerLayerInterface this) jm_getCapital_0))
                (send _capital jm_addMoney_1 _downgradeCost)
                (when (not (send (get-field f_rtsPlayerLayerInterface this) jm_implmentsArtificialIntelligenceCompositeInterface_0))
                    (begin
                    (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_downgradeGameNotificationEvent this))))))) (jloop)))))
        (when _anyChanged
            (begin
            (set! _rtsPlayerGameInput (send (get-field f_rtsPlayerLayerInterface this) jm_getPlayerGameInput_0))
            (send _rtsPlayerGameInput jm_updatePaintable_0))))))
    (define/public (jm_initInputProcessors_0)
    (let ()
      (let/ec jreturn
        (vector-set! (get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_NUM1) (SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew_1 this))
        (vector-set! (get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_NUM3) (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1 this))
        (GameInputProcessorUtil.jm_init_1 (get-field f_inputProcessorArray this)))))
    (define/public (jm_processInputKey_1 _key)
    (let ()
      (let/ec jreturn
        (when (not (JR.null? (get-field f_selectedRTSLayersList this)))
            (begin
            (JR.className (vector-ref (get-field f_inputProcessorArray this) _key)))))))
    (define/public (jm_processInput_1 _layerManager)
    (let ([_size JR.null][_key JR.null][_gameKeyEvent JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (JR.className (get-field f_logUtil this)))])
            (set! _size (send (get-field f_list this) jm_size_0))
            (set! _key 0)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _gameKeyEvent (send (get-field f_list this) jm_get_1 _index))
                (set! _key (send _gameKeyEvent jm_getKey_0))
                (send this jm_processInputKey_1 _key))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (if (get-field f_isSingleKeyProcessing this)
                (begin
                (send this jm_clear_0))
                (begin
                (send this jm_update_0)))))))
    (define/public (jm_getSelectedBasicArrayList_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_selectedRTSLayersList this)))))
    (define/public (jm_addSelectedRTSLayer_1 _selectedLayer)
    (let ()
      (let/ec jreturn
        (set-field! f_paintSelectedRTSLayersList this (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
        (if (eq? _selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (begin
            (send this jm_deselectAll_0)
            (send (get-field f_selectedRTSLayersList this) jm_clear_0))
            (begin
            (when (not (send (get-field f_selectedRTSLayersList this) jm_contains_1 _selectedLayer))
                (begin
                (send (get-field f_selectedRTSLayersList this) jm_add_1 _selectedLayer)))))
        (set-field! f_paintSelectedRTSLayersList this (get-field f_selectedRTSLayersList this)))))
    (define/public (jm_setSelectedRTSLayer_1 _selectedLayer)
    (let ([_stringBuffer JR.null][_tempList JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 "Selected Layer: ")
        (when (not (JR.null? _selectedLayer))
            (begin
            (send _stringBuffer jm_append_1 (send _selectedLayer jm_getName_0))))
        (JR.className (get-field f_logUtil this))
        (set-field! f_paintSelectedRTSLayersList this (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
        (send (get-field f_selectRTSLayerVisitorInterface this) jm_visit_1 _selectedLayer)
        (send this jm_deselectAll_0)
        (when (> (send (get-field f_selectedRTSLayersList this) jm_size_0) 0)
            (begin
            (send (send this jm_getPreSelectedRTSLayersList_0) jm_clear_0)
            (set! _tempList (send this jm_getPreSelectedRTSLayersList_0))
            (set-field! f_preSelectedRTSLayersList this (get-field f_selectedRTSLayersList this))
            (set-field! f_selectedRTSLayersList this _tempList)
            (JR.className (get-field f_logUtil this))))
        (when (not (eq? _selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (send (get-field f_selectedRTSLayersList this) jm_add_1 _selectedLayer)))
        (set-field! f_paintSelectedRTSLayersList this (get-field f_selectedRTSLayersList this)))))
    (define/public (jm_getLastSelectedRtsLayer_0)
    (let ()
      (let/ec jreturn
        (if (send this jm_isAnyRTSLayerSelected_0)
            (begin
            (jreturn (send (get-field f_selectedRTSLayersList this) jm_get_1 (JR.i32 (- (send (get-field f_selectedRTSLayersList this) jm_size_0) 1)))))
            (begin
            (jreturn (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))))
    (define/public (jm_selectAllPreselected_0)
    (let ([_stringBuffer JR.null][_rtsLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 "Select all Preselected: ")
        (send _stringBuffer jm_append_1 (send (get-field f_preSelectedRTSLayersList this) jm_toString_0))
        (JR.className (get-field f_logUtil this))
        (begin
            (set! _index (JR.i32 (- (send (get-field f_preSelectedRTSLayersList this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _rtsLayer (send (get-field f_preSelectedRTSLayersList this) jm_get_1 _index))
            (send _rtsLayer jm_select_0))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_deselectAllPreselected_0)
    (let ([_stringBuffer JR.null][_rtsLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 "Deselect all Preselected: ")
        (send _stringBuffer jm_append_1 (send (get-field f_preSelectedRTSLayersList this) jm_toString_0))
        (JR.className (get-field f_logUtil this))
        (begin
            (set! _index (JR.i32 (- (send (get-field f_preSelectedRTSLayersList this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _rtsLayer (send (get-field f_preSelectedRTSLayersList this) jm_get_1 _index))
            (send _rtsLayer jm_deselect_0))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (send (get-field f_preSelectedRTSLayersList this) jm_clear_0))))
    (define/public (jm_deselectAll_0)
    (let ([_rtsLayer JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (send (get-field f_selectedRTSLayersList this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _rtsLayer (send (get-field f_selectedRTSLayersList this) jm_get_1 _index))
            (send _rtsLayer jm_deselect_0))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_isAnyRTSLayerSelected_0)
    (let ()
      (let/ec jreturn
        (when (= (send (get-field f_selectedRTSLayersList this) jm_size_0) 0)
            (begin
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_getPaintSelectedRTSLayersList_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_paintSelectedRTSLayersList this)))))
    (define/public (jm_getPreSelectedRTSLayersList_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_preSelectedRTSLayersList this)))))))
(define (SelectedRTSLayersPlayerGameInput.jclassValue) SelectedRTSLayersPlayerGameInput%)

(JR.registerClass! SelectedRTSLayersPlayerGameInput% PlayerGameInput% #f)

(define (SelectedRTSLayersPlayerGameInput.jinit_5 this _towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface)
  (PlayerGameInput.jinit_3 this _list (BasicArrayListD.jnew_0) _playerInputId)
    (set-field! f_inputProcessorArray this (JR.newArray JR.null (get-field f_MAX (InputFactory.jm_getInstance_0))))
    
    (set-field! f_isSingleKeyProcessing this (or (send (Features.jm_getInstance_0) jm_isFeature_1 (get-field f_SINGLE_KEY_REPEAT_PRESS (InputFeatureFactory.jm_getInstance_0))) (send (Features.jm_getInstance_0) jm_isFeature_1 (get-field f_SINGLE_KEY_PRESS (InputFeatureFactory.jm_getInstance_0)))))
    (set-field! f_selectedRTSLayersList this (BasicArrayListD.jnew_0))
    (set-field! f_preSelectedRTSLayersList this (BasicArrayListD.jnew_0))
    (set-field! f_paintSelectedRTSLayersList this (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
    
    
    
    
    
    (let ([_smallIntegerSingletonFactory JR.null][_basicColorFactory JR.null])
      (let/ec jreturn
        (void)
        (send this jm_initInputProcessors_0)
        (set-field! f_rtsPlayerLayerInterface this _rtsPlayerLayerInterface)
        (set-field! f_list this _list)
        (set-field! f_selectRTSLayerVisitorInterface this (send _selectRTSLayerVisitorFactoryInterface jm_create_1 this))
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (set-field! f_upgradeGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_UPGRADE (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_PINK _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (set-field! f_noMoneyGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_NO_MONEY (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_PINK _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (set-field! f_downgradeGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_DOWNGRADE (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_PINK _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0)))))))
(define (SelectedRTSLayersPlayerGameInput.jnew_5 _towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface)
  (JR.clinitChain PlayerGameInput%)
  (define this (new SelectedRTSLayersPlayerGameInput% [jclass "SelectedRTSLayersPlayerGameInput"]))
  (SelectedRTSLayersPlayerGameInput.jinit_5 this _towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface)
  this)



