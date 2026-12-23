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
;; package org.allbinary.game.ag.layer.hud.basic

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHud.rkt"
  "../../../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/advertisement/GameAdStateFactory.rkt" (GameAdStateFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/canvas/Processor.rkt" (Processor.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotification.rkt" (GameNotification.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/graphics/CustomGPoint.rkt" (CustomGPoint.jm_getInstance3_2 CustomGPoint.jstatic_NULL_CUSTOM_POINT)])
(lazy-require ["../../../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstance_1)])
(lazy-require ["./SetAndRemoveProcessor.rkt" (SetAndRemoveProcessor.jnew_1)])
(lazy-require ["./NextUnremoveableProcessor.rkt" (NextUnremoveableProcessor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHud.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define PlayerGameNotificationHud%
  (class GameNotificationHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud")
    (inherit/super jm_paintString_2)
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_EMPTY_STRING JR.null])
    (field [f_timeDelayHelper JR.null])
    (field [f_circularIndexUtil JR.null])
    (field [f_gameNotification JR.null])
    (field [f_permanentGameNotification JR.null])
    (field [f_setAndRemoveProcessor JR.null])
    (field [f_nextUnremoveableProcessor JR.null])
    (field [f_processor JR.null])
    (field [f_PERMANENT_GAME_NOTIFICATION JR.null])
    (field [f_lastString JR.null])
    (field [f_string JR.null])
    (field [f_point JR.null])
    (field [f_width 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null][_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_UPDATE _commonStrings) _e)))])
            (super jm_updateMeasurement_1 _graphics)
            (set! _font (JR.send _graphics jm_getFont_0))
            (JR.set-field! f_width this (JR.send _font jm_stringWidth_1 (JR.get-field f_string this)))
            (JR.send (JR.get-field f_processor this) jm_process_0)
            (JR.set-field! f_processor this (Processor.jm_getInstance_0))))))
    (define/override (jm_getPoint_2 _x _y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_point this (CustomGPoint.jm_getInstance3_2 0 0))
        (JR.send (JR.get-field f_point this) jm_setX_1 _x)
        (JR.send (JR.get-field f_point this) jm_setY_1 _y)
        (jreturn (JR.get-field f_point this)))))
    (define/override (jm_add_4 _string _seconds _basicColor _permanent)
    (let ()
      (let/ec jreturn
        (if _permanent
            (begin
            (when (not (eq? (JR.get-field f_lastString this) _string))
                (begin
                (JR.set-field! f_lastString this _string)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_PERMANENT_GAME_NOTIFICATION this)) jm_append_1 _string) jm_toString_0) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)))))
            (JR.send (JR.get-field f_permanentGameNotification this) jm_add_3 _string _seconds _basicColor)
            (JR.send (JR.get-field f_circularIndexUtil this) jm_setSize_1 (JR.send (JR.get-field f_permanentGameNotification this) jm_getSize_0)))
            (begin
            (JR.send (JR.get-field f_gameNotification this) jm_add_3 _string _seconds _basicColor))))))
    (define/override (jm_processTick_0)
    (let ([_gameAdState JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_timeDelayHelper this) jm_isTime_1 (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this)))
            (begin
            (set! _gameAdState (JR.send (GameAdStateFactory.jm_getInstance_0) jm_getCurrentInstance_0))
            (if (JR.send _gameAdState jm_isShowingAtLocation_1 (JR.send this jm_getLocation_0))
                (begin
                (JR.set-field! f_offsetY this (JR.i32 (- 54))))
                (begin
                (JR.set-field! f_offsetY this 0)))
            (if (> (JR.send (JR.get-field f_gameNotification this) jm_getSize_0) 0)
                (begin
                (JR.send this jm_setAndRemove_0))
                (if (> (JR.send (JR.get-field f_permanentGameNotification this) jm_getSize_0) 0)
                (begin
                (JR.send this jm_setNextUnremoveable_0))
                (begin
                (JR.set-field! f_string this (JR.get-field f_EMPTY_STRING this))))))))))
    (define/public (jm_setAndRemove_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_string this (JR.send (JR.get-field f_stringList (JR.get-field f_gameNotification this)) jm_removeAt_1 0))
        (JR.set-field! f_processor this (JR.get-field f_setAndRemoveProcessor this))
        (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this)))))
    (define/public (jm_setAndRemoveProcess_0)
    (let ([_time JR.null][_iTime JR.null])
      (let/ec jreturn
        (JR.send this jm_setX_1 (arithmetic-shift (JR.i32 (- (JR.send (JR.get-field f_displayInfo this) jm_getLastWidth_0) (JR.get-field f_width this))) (- (bitwise-and 1 31))))
        (JR.send (JR.get-field f_point this) jm_setX_1 (JR.send this jm_getX_0))
        (JR.send (JR.get-field f_point this) jm_setY_1 (JR.send this jm_getY_0))
        (set! _time (JR.send (JR.get-field f_timeList (JR.get-field f_gameNotification this)) jm_removeAt_1 0))
        (set! _iTime (JR.i32 (* (JR.i32 (JR.toIntegral _time)) 1000)))
        (when (= _iTime 0)
            (begin
            (set! _iTime 500)))
        (JR.set-field! f_delay (JR.get-field f_timeDelayHelper this) _iTime)
        (JR.send this jm_setBasicColorP_1 (JR.send (JR.get-field f_colorList (JR.get-field f_gameNotification this)) jm_removeAt_1 0)))))
    (define/public (jm_setNextUnremoveable_0)
    (let ([_index JR.null])
      (let/ec jreturn
        (set! _index (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0))
        (JR.set-field! f_string this (vector-ref (JR.get-field f_objectArray (JR.get-field f_stringList (JR.get-field f_permanentGameNotification this))) _index))
        (JR.set-field! f_processor this (JR.get-field f_nextUnremoveableProcessor this))
        (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this)))))
    (define/public (jm_setNextUnremoveableProcess_0)
    (let ([_index JR.null][_time JR.null])
      (let/ec jreturn
        (set! _index (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0))
        (JR.send this jm_setX_1 (arithmetic-shift (JR.i32 (- (JR.send (JR.get-field f_displayInfo this) jm_getLastWidth_0) (JR.get-field f_width this))) (- (bitwise-and 1 31))))
        (JR.send (JR.get-field f_point this) jm_setX_1 (JR.send this jm_getX_0))
        (JR.send (JR.get-field f_point this) jm_setY_1 (JR.send this jm_getY_0))
        (set! _time (vector-ref (JR.get-field f_objectArray (JR.get-field f_timeList (JR.get-field f_permanentGameNotification this))) _index))
        (JR.set-field! f_delay (JR.get-field f_timeDelayHelper this) (JR.i32 (* (JR.i32 (JR.toIntegral _time)) 1000)))
        (JR.send this jm_setBasicColorP_1 (vector-ref (JR.get-field f_objectArray (JR.get-field f_colorList (JR.get-field f_permanentGameNotification this))) _index))
        (JR.send (JR.get-field f_circularIndexUtil this) jm_next_0))))
    (define/override (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gameNotification this) jm_clear_0)
        (JR.send (JR.get-field f_permanentGameNotification this) jm_clear_0))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (super jm_paintString_2 _graphics (JR.get-field f_string this)))))))
(define (PlayerGameNotificationHud.jclassValue) PlayerGameNotificationHud%)
(JR.registerType "PlayerGameNotificationHud" PlayerGameNotificationHud%)

(JR.registerClass! PlayerGameNotificationHud% GameNotificationHud% #f)

(define (PlayerGameNotificationHud.jinit_4 this _location _direction _bufferZone _basicColor)
  (GameNotificationHud.jinit_4 this _location _direction _bufferZone _basicColor)
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_displayInfo this (DisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 0))
    
    (set-field! f_gameNotification this (GameNotification.jnew_0))
    (set-field! f_permanentGameNotification this (GameNotification.jnew_0))
    (set-field! f_setAndRemoveProcessor this (SetAndRemoveProcessor.jnew_1 this))
    (set-field! f_nextUnremoveableProcessor this (NextUnremoveableProcessor.jnew_1 this))
    (set-field! f_processor this (Processor.jm_getInstance_0))
    (set-field! f_PERMANENT_GAME_NOTIFICATION this "Permanent Game Notification: ")
    (set-field! f_lastString this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_string this (JR.get-field f_EMPTY_STRING this))
    (set-field! f_point this (CustomGPoint.jstatic_NULL_CUSTOM_POINT))
    
    (let ([_gameNotificationEventHandler JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_circularIndexUtil this (CircularIndexUtil.jm_createInstance_1 0))
        (set! _gameNotificationEventHandler (GameNotificationEventHandler.jm_getInstance_0))
        (JR.send _gameNotificationEventHandler jm_removeAllListeners_0)
        (JR.send _gameNotificationEventHandler jm_addListenerInterface_1 this))))
(define (PlayerGameNotificationHud.jnew_4 _location _direction _bufferZone _basicColor)
  (JR.clinitChain GameNotificationHud%)
  (define this (new PlayerGameNotificationHud% [jclass "PlayerGameNotificationHud"]))
  (PlayerGameNotificationHud.jinit_4 this _location _direction _bufferZone _basicColor)
  this)



