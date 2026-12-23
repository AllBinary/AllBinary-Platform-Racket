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
;; package org.allbinary.game.ag.ai

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/ai/BasicAI.rkt"
  "../../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.rkt"
  "../../../../../org/allbinary/game/tracking/TrackingEventListenerInterface.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_NUM1 Canvas.jstatic_LEFT Canvas.jstatic_DOWN Canvas.jstatic_UP Canvas.jstatic_RIGHT)])
(lazy-require ["../../../../../org/allbinary/direction/Direction.rkt" (Direction.jm_getInstance_1)])
(lazy-require ["../../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/combat/destroy/event/DestroyedEventHandler.rkt" (DestroyedEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEventHandler.rkt" (TrackingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/math/MathUtil.rkt" (MathUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/BasicAI.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/tracking/TrackingEventListenerInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.rkt"))

(define DiveAndDirectionalTrackingAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI")
    (inherit/super jm_processKeyAI_1)
    (field [f_mathUtil JR.null])
    (field [f_directionFactory JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_timeDelayHelper JR.null])
    (field [f_list JR.null])
    (field [f_directionalInterface JR.null])
    (field [f_velocityInterface JR.null])
    (field [f_directionToKeyMap JR.null])
    (field [f_initialDropped #f])
    (field [f_diveP #f])
    (field [f_directionOfTarget JR.null])
    (field [f_MIN_DISTANCE 0])
    (field [f_lastTrackingLayerInterface JR.null])
    (field [f_artificialIntelligenceInterface JR.null])
    (field [f_aiVistor JR.null])
    (field [f_lastDirection JR.null])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_isBeyondTarget_0)
            (begin
            (JR.send this jm_init_0)
            (JR.send (JR.get-field f_velocityInterface this) jm_zero_0)))
        (if (not (JR.get-field f_diveP this))
            (begin
            (JR.send this jm_target_1 _allBinaryLayerManager))
            (begin
            (JR.send this jm_dive_0)
            (JR.send this jm_attack_0)))
        (JR.send (JR.get-field f_list this) jm_clear_0))))
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_diveP this #f)
        (JR.set-field! f_directionOfTarget this (JR.get-field f_NOT_BORDERED_WITH (DirectionFactory.jm_getInstance_0)))
        (JR.send (TrackingEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this))))
    (define/public (jm_target_1 _allBinaryLayerManager)
    (let ([_lastTrackingEvent JR.null][_layerInterface JR.null][_ownerLayerInterface JR.null][_groupArray JR.null][_ownerGroupArray JR.null][_x JR.null][_y JR.null][_yDistance JR.null][_xDistance JR.null][_directionFactory JR.null])
      (let/ec jreturn
        (when (= (JR.send (JR.get-field f_list this) jm_size_0) 0)
            (begin
            (jreturn (void))))
        (set! _lastTrackingEvent (JR.send (JR.get-field f_list this) jm_removeAt_1 0))
        (JR.set-field! f_lastTrackingLayerInterface this (JR.send _lastTrackingEvent jm_getLayerInterface_0))
        (set! _layerInterface (JR.get-field f_lastTrackingLayerInterface this))
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _groupArray (JR.send _layerInterface jm_getGroupInterface_0))
        (set! _ownerGroupArray (JR.send _ownerLayerInterface jm_getGroupInterface_0))
        (when (eq? _groupArray _ownerGroupArray)
            (begin
            (jreturn (void))))
        (set! _x (JR.send (JR.get-field f_lastTrackingLayerInterface this) jm_getXP_0))
        (set! _y (JR.send (JR.get-field f_lastTrackingLayerInterface this) jm_getYP_0))
        (set! _yDistance (JR.i32 (- (JR.i32 (- (JR.send _ownerLayerInterface jm_getYP_0) _y)) (JR.send _ownerLayerInterface jm_getHeight_0))))
        (set! _xDistance (JR.i32 (- (JR.i32 (- (JR.send _ownerLayerInterface jm_getXP_0) _x)) (JR.send _ownerLayerInterface jm_getWidth_0))))
        (set! _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (> (JR.send (JR.get-field f_mathUtil this) jm_abs_1 _yDistance) (JR.send (JR.get-field f_mathUtil this) jm_abs_1 _xDistance))
            (begin
            (if (> _yDistance (JR.get-field f_MIN_DISTANCE this))
                (begin
                (JR.set-field! f_directionOfTarget this (JR.get-field f_UP _directionFactory)))
                (when (< _yDistance (JR.i32 (- (JR.get-field f_MIN_DISTANCE this))))
                (begin
                (JR.set-field! f_directionOfTarget this (JR.get-field f_DOWN _directionFactory))))))
            (begin
            (if (> _xDistance (JR.get-field f_MIN_DISTANCE this))
                (begin
                (JR.set-field! f_directionOfTarget this (JR.get-field f_LEFT _directionFactory)))
                (when (< _xDistance (JR.i32 (- (JR.get-field f_MIN_DISTANCE this))))
                (begin
                (JR.set-field! f_directionOfTarget this (JR.get-field f_RIGHT _directionFactory)))))))
        (when (and (not (JR.get-field f_initialDropped this)) (not (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_NOT_BORDERED_WITH _directionFactory))))
            (begin
            (JR.send this jm_drop_0)))
        (when (JR.get-field f_initialDropped this)
            (begin
            (if (or (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_UP _directionFactory)) (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_DOWN _directionFactory)))
                (begin
                (JR.send this jm_verticalTargeting_1 _x))
                (if (or (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_LEFT _directionFactory)) (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_RIGHT _directionFactory)))
                (begin
                (JR.send this jm_horizontalTargeting_1 _y))
                (begin
                (JR.send (JR.get-field f_artificialIntelligenceInterface this) jm_processAI_1 _allBinaryLayerManager)))))))))
    (define/public (jm_verticalTargeting_1 _x)
    (let ([_ownerLayerInterface JR.null])
      (let/ec jreturn
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (when (< (JR.send _ownerLayerInterface jm_getXP_0) _x)
            (begin
            (JR.send this jm_moveRight_0)))
        (when (> (JR.send _ownerLayerInterface jm_getXP_0) _x)
            (begin
            (JR.send this jm_moveLeft_0)))
        (when (and (> (JR.send _ownerLayerInterface jm_getXP_0) (JR.i32 (- _x 3))) (< (JR.send _ownerLayerInterface jm_getXP_0) (JR.i32 (+ _x 3))))
            (begin
            (JR.send this jm_setDive_0))))))
    (define/public (jm_horizontalTargeting_1 _y)
    (let ([_ownerLayerInterface JR.null])
      (let/ec jreturn
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (when (< (JR.send _ownerLayerInterface jm_getYP_0) _y)
            (begin
            (JR.send this jm_moveDown_0)))
        (when (> (JR.send _ownerLayerInterface jm_getYP_0) _y)
            (begin
            (JR.send this jm_moveUp_0)))
        (when (and (> (JR.send _ownerLayerInterface jm_getYP_0) (JR.i32 (- _y 3))) (< (JR.send _ownerLayerInterface jm_getYP_0) (JR.i32 (+ _y 3))))
            (begin
            (JR.send this jm_setDive_0))))))
    (define/public (jm_setDive_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_diveP this #t)
        (JR.send (JR.get-field f_velocityInterface this) jm_zero_0)
        (JR.send (TrackingEventHandler.jm_getInstance_0) jm_removeListener_1 this))))
    (define/public (jm_moveRight_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setLastDirection_1 (JR.get-field f_RIGHT (JR.get-field f_directionFactory this)))
        (JR.send (JR.get-field f_directionalInterface this) jm_setFrameByDirection_1 (JR.get-field f_lastDirection this))
        (JR.send (JR.get-field f_aiVistor this) jm_visit_1 this))))
    (define/public (jm_moveLeft_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setLastDirection_1 (JR.get-field f_LEFT (JR.get-field f_directionFactory this)))
        (JR.send (JR.get-field f_directionalInterface this) jm_setFrameByDirection_1 (JR.get-field f_lastDirection this))
        (JR.send (JR.get-field f_aiVistor this) jm_visit_1 this))))
    (define/public (jm_moveDown_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setLastDirection_1 (JR.get-field f_DOWN (JR.get-field f_directionFactory this)))
        (JR.send (JR.get-field f_directionalInterface this) jm_setFrameByDirection_1 (JR.get-field f_lastDirection this))
        (JR.send (JR.get-field f_aiVistor this) jm_visit_1 this))))
    (define/public (jm_moveUp_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setLastDirection_1 (JR.get-field f_UP (JR.get-field f_directionFactory this)))
        (JR.send (JR.get-field f_directionalInterface this) jm_setFrameByDirection_1 (JR.get-field f_lastDirection this))
        (JR.send (JR.get-field f_aiVistor this) jm_visit_1 this))))
    (define/public (jm_dive_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_directionalInterface this) jm_setFrameByDirection_1 (JR.get-field f_directionOfTarget this))
        (JR.send (JR.get-field f_aiVistor this) jm_visit_1 this))))
    (define/public (jm_attack_0)
    (let ()
      (let/ec jreturn
        (super jm_processKeyAI_1 (Canvas.jstatic_KEY_NUM1)))))
    (define/public (jm_drop_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_timeDelayHelper this) jm_isTime_1 (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this)))
            (begin
            (JR.set-field! f_initialDropped this #t)
            (JR.send (JR.get-field f_aiVistor this) jm_visit_1 this))))))
    (define/public (jm_isBeyondTarget_0)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_DOWN (JR.get-field f_directionFactory this)))
            (begin
            (if (> (JR.send (JR.send this jm_getOwnerLayerInterface_0) jm_getYP_0) (JR.i32 (+ (JR.send (JR.get-field f_lastTrackingLayerInterface this) jm_getYP_0) (JR.get-field f_MIN_DISTANCE this))))
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))
            (if (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_UP (JR.get-field f_directionFactory this)))
            (begin
            (if (< (JR.send (JR.send this jm_getOwnerLayerInterface_0) jm_getYP_0) (JR.i32 (+ (JR.send (JR.get-field f_lastTrackingLayerInterface this) jm_getYP_0) (JR.get-field f_MIN_DISTANCE this))))
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))
            (if (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_RIGHT (JR.get-field f_directionFactory this)))
            (begin
            (if (> (JR.send (JR.send this jm_getOwnerLayerInterface_0) jm_getXP_0) (JR.i32 (+ (JR.send (JR.get-field f_lastTrackingLayerInterface this) jm_getXP_0) (JR.get-field f_MIN_DISTANCE this))))
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))
            (if (eq? (JR.get-field f_directionOfTarget this) (JR.get-field f_LEFT (JR.get-field f_directionFactory this)))
            (begin
            (if (< (JR.send (JR.send this jm_getOwnerLayerInterface_0) jm_getXP_0) (JR.i32 (+ (JR.send (JR.get-field f_lastTrackingLayerInterface this) jm_getXP_0) (JR.get-field f_MIN_DISTANCE this))))
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))
            (begin
            (jreturn #f)))))))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onMovement_1 _trackingEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_add_1 _trackingEvent))))
    (define/public (jm_onDestroyed_1 _destroyedEvent)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.send this jm_getOwnerLayerInterface_0) (JR.send _destroyedEvent jm_getLayerInterface_0))
            (begin
            (JR.send (TrackingEventHandler.jm_getInstance_0) jm_removeListener_1 this)
            (JR.send (DestroyedEventHandler.jm_getInstance_0) jm_removeListener_1 this)
            (JR.send (JR.get-field f_list this) jm_clear_0))))))
    (define/public (jm_setLastDirection_1 _lastDirection)
    (let ([_value JR.null])
      (let/ec jreturn
        (JR.set-field! f_lastDirection this _lastDirection)
        (set! _value (JR.send (JR.send this jm_getLastDirection_0) jm_getValue_0))
        (when (< _value 4)
            (begin
            (super jm_setLastKey_1 (vector-ref (JR.get-field f_directionToKeyMap this) _value)))))))
    (define/override (jm_setLastKey_1 _lastKey)
    (let ()
      (let/ec jreturn
        (super jm_setLastKey_1 _lastKey)
        (if (= (JR.send this jm_getLastKey_0) (Canvas.jstatic_LEFT))
            (begin
            (JR.set-field! f_lastDirection this (JR.get-field f_LEFT (DirectionFactory.jm_getInstance_0))))
            (if (= (JR.send this jm_getLastKey_0) (Canvas.jstatic_DOWN))
            (begin
            (JR.set-field! f_lastDirection this (JR.get-field f_DOWN (DirectionFactory.jm_getInstance_0))))
            (if (= (JR.send this jm_getLastKey_0) (Canvas.jstatic_UP))
            (begin
            (JR.set-field! f_lastDirection this (JR.get-field f_UP (DirectionFactory.jm_getInstance_0))))
            (when (= (JR.send this jm_getLastKey_0) (Canvas.jstatic_RIGHT))
            (begin
            (JR.set-field! f_lastDirection this (JR.get-field f_RIGHT (DirectionFactory.jm_getInstance_0)))))))))))
    (define/public (jm_getLastDirection_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastDirection this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (JR.send _stringBuffer jm_append_1 " LastDirection: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.send this jm_getLastDirection_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (DiveAndDirectionalTrackingAI.jclassValue) DiveAndDirectionalTrackingAI%)
(JR.registerType "DiveAndDirectionalTrackingAI" DiveAndDirectionalTrackingAI%)

(JR.registerClass! DiveAndDirectionalTrackingAI% BasicAI% #f)

(define (DiveAndDirectionalTrackingAI.jinit_4 this _ownerLayerInterface _artificialIntelligenceInterface _gameInput _visitor)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (set-field! f_mathUtil this (MathUtil.jm_getInstance_0))
    (set-field! f_directionFactory this (DirectionFactory.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 500))
    (set-field! f_list this (BasicArrayListD.jnew_0))
    
    
    (set-field! f_directionToKeyMap this (JR.typedArray #\I (vector (Canvas.jstatic_LEFT) (Canvas.jstatic_DOWN) (Canvas.jstatic_UP) (Canvas.jstatic_RIGHT))))
    
    
    (set-field! f_directionOfTarget this (Direction.jm_getInstance_1 0))
    (set-field! f_MIN_DISTANCE this 40)
    (set-field! f_lastTrackingLayerInterface this (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    
    
    (set-field! f_lastDirection this (JR.get-field f_NO_DIRECTION (DirectionFactory.jm_getInstance_0)))
    (let ([_directionalCompositeInterface JR.null][_velocityInterfaceCompositeInterface JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_aiVistor this _visitor)
        (JR.set-field! f_artificialIntelligenceInterface this _artificialIntelligenceInterface)
        (set! _directionalCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
        (JR.set-field! f_directionalInterface this (JR.send _directionalCompositeInterface jm_getDirectionalInterface_0))
        (set! _velocityInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
        (JR.set-field! f_velocityInterface this (JR.send _velocityInterfaceCompositeInterface jm_getVelocityProperties_0))
        (JR.send (DestroyedEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this)
        (JR.send this jm_init_0))))
(define (DiveAndDirectionalTrackingAI.jnew_4 _ownerLayerInterface _artificialIntelligenceInterface _gameInput _visitor)
  (JR.clinitChain BasicAI%)
  (define this (new DiveAndDirectionalTrackingAI% [jclass "DiveAndDirectionalTrackingAI"]))
  (DiveAndDirectionalTrackingAI.jinit_4 this _ownerLayerInterface _artificialIntelligenceInterface _gameInput _visitor)
  this)



