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
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./RTSFormInput.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/RTSGameStrings.rkt" (RTSGameStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/rts/technology/event/TechEventHandler.rkt" (TechEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/BuildingSound.rkt" (BuildingSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent.rkt" (GameNotificationEvent.jnew_5)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt" (AllBinaryEventObject.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RTSFormInput.rkt"))

(define TechRTSFormInput%
  (class RTSFormInput%
    (super-new)
    (inherit/super jm_process_1)
    (field [f_EVENT JR.null])
    (field [f_noMoneyGameNotificationEvent JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (send (get-field f_noMoneyGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0)))))
    (define/override (jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex)
    (let ([_commonStrings JR.null][_stringMaker JR.null][_technologyRTSInterfaceImageItem JR.null][_rtsInterface JR.null][_cost JR.null][_capital JR.null])
      (let/ec jreturn
        (super jm_process_1 _layerManager)
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _stringMaker (StringMaker.jnew_0))
        (set! _technologyRTSInterfaceImageItem _item)
        (set! _rtsInterface (send _technologyRTSInterfaceImageItem jm_getRtsInterface_0))
        (JR.className (get-field f_logUtil this))
        (when (send _rtsInterface jm_isUpgradeable_0)
            (begin
            (set! _cost (send _rtsInterface jm_getUpgradeCost_0))
            (set! _capital (send _rtsPlayerLayerInterface jm_getCapital_0))
            (send _stringMaker jm_delete_2 0 (send _stringMaker jm_length_0))
            (JR.className (get-field f_logUtil this))
            (if (<= _cost (send _capital jm_getTotalMoney_0))
                (begin
                (send _rtsPlayerLayerInterface jm_add_1 (BuildingSound.jm_getInstance_0))
                (send _capital jm_removeMoney_1 _cost)
                (send _rtsInterface jm_upgrade_0)
                (send _technologyRTSInterfaceImageItem jm_update_0)
                (send (TechEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_EVENT this)))
                (begin
                (send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
                (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                    (begin
                    (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_noMoneyGameNotificationEvent this)))))))))))))
(define (TechRTSFormInput.jclassValue) TechRTSFormInput%)

(JR.registerClass! TechRTSFormInput% RTSFormInput% #f)

(define (TechRTSFormInput.jinit_1 this _groupInterface)
  (RTSFormInput.jinit_1 this _groupInterface)
    (set-field! f_EVENT this (AllBinaryEventObject.jnew_1 this))
    
    (let ([_basicColorFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (set-field! f_noMoneyGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_NO_MONEY (RTSGameStrings.jm_getInstance_0)) (send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0)))))))
(define (TechRTSFormInput.jnew_1 _groupInterface)
  (JR.clinitChain RTSFormInput%)
  (define this (new TechRTSFormInput% [jclass "TechRTSFormInput"]))
  (TechRTSFormInput.jinit_1 this _groupInterface)
  this)



