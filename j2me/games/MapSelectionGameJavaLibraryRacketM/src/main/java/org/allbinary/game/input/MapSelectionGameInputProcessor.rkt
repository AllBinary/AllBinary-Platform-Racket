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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/canvas/Processor.rkt"
  "../../../../org/allbinary/thread/ABRunnable.rkt"
  "./GameInputProcessorInterface.rkt"
  "./PlayerGameInputCompositeInterface.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_LEFT Canvas.jstatic_RIGHT Canvas.jstatic_UP Canvas.jstatic_DOWN Canvas.jstatic_KEY_NUM0)])
(lazy-require ["../../../../org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil.rkt" (LockedFeatureNotificationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/system/security/licensing/LockedUtil.rkt" (LockedUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/GameKeyEventHandler.rkt" (GameKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/GameKeyEventUtil.rkt" (GameKeyEventUtil.jm_getKey_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory.rkt" (SecondaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/SelectSound.rkt" (SelectSound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/ThreadObjectUtil.rkt" (ThreadObjectUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./GameInputProcessorComposite.rkt" (GameInputProcessorComposite.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/canvas/Processor.rkt"))
(provide (all-from-out "./GameInputProcessorInterface.rkt"))
(provide (all-from-out "./PlayerGameInputCompositeInterface.rkt"))

(define MapSelectionGameInputProcessor%
  (class Processor%
    (super-new)
    (field [f_logUtil JR.null])
    (field [f_gameCanvas JR.null])
    (field [f_raceTrackGeographicMapInterfaceFactoryInterface JR.null])
    (field [f_preGameSelectorPaintable JR.null])
    (field [f_inputTimeHelper JR.null])
    (field [f_playerGameInput JR.null])
    (field [f_lockedIndex 0])
    (field [f_abRunnable JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (send (send this jm_getPlayerGameInput_0) jm_update_0))))
    (define/public (jm_onInput_1 _list)
    (let ([_size JR.null][_anyType JR.null][_key JR.null][_selectedIndex JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _anyType (send _list jm_get_1 _index))
            (set! _key (GameKeyEventUtil.jm_getKey_1 _anyType))
            (if (or (or (or (= _key (Canvas.jstatic_LEFT)) (= _key (Canvas.jstatic_RIGHT))) (= _key (Canvas.jstatic_UP))) (= _key (Canvas.jstatic_DOWN)))
                (begin
                (when (send (get-field f_inputTimeHelper this) jm_isTimeTNT_0)
                    (begin
                    (send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_add_1 (SelectSound.jm_getInstance_0))
                    (JR.className (send (get-field f_preGameSelectorPaintable this) jm_getPreGameSelectionForm_0))
                    (jbreak (void)))))
                (when (= _key (Canvas.jstatic_KEY_NUM0))
                (begin
                (set! _selectedIndex (JR.className (send (get-field f_preGameSelectorPaintable this) jm_getPreGameSelectionForm_0)))
                (if (or (< _selectedIndex (get-field f_lockedIndex this)) (not (send (LockedUtil.jm_getInstance_0) jm_isLocked_0)))
                    (begin
                    (when (not (send (get-field f_abRunnable this) jm_isRunning_0))
                        (begin
                        (send (get-field f_abRunnable this) jm_setRunning_1 #t)
                        (send (ThreadObjectUtil.jm_getInstance_0) jm_processThread_1 (get-field f_abRunnable this))))
                    (jbreak (void)))
                    (begin
                    (send (LockedFeatureNotificationUtil.jm_getInstance_0) jm_fire_0))))))
            (send _list jm_clear_0))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_processInput_1 _layerManager)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_initInputProcessors_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (send this jm_toString_0)))))
    (define/public (jm_getPlayerGameInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_playerGameInput this)))))))
(define (MapSelectionGameInputProcessor.jclassValue) MapSelectionGameInputProcessor%)

(JR.registerClass! MapSelectionGameInputProcessor% Processor% #f)

(define (MapSelectionGameInputProcessor.jinit_4 this _gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex)
  (Processor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (set-field! f_inputTimeHelper this (TimeDelayHelper.jnew_1 650))
    
    
    (set-field! f_abRunnable this (MapSelectionGameInputProcessor_MapSelectionRunnable.jnew_1 this))
    (let ()
      (let/ec jreturn
        (set-field! f_gameCanvas this _gameCanvas)
        (set-field! f_raceTrackGeographicMapInterfaceFactoryInterface this _raceTrackGeographicMapInterfaceFactoryInterface)
        (set-field! f_preGameSelectorPaintable this _mapSelectorPaintable)
        (set-field! f_playerGameInput this (GameInputProcessorComposite.jnew_2 "Map Selection" this))
        (set-field! f_lockedIndex this _lockedIndex))))
(define (MapSelectionGameInputProcessor.jnew_4 _gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex)
  (JR.clinitChain Processor%)
  (define this (new MapSelectionGameInputProcessor% [jclass "MapSelectionGameInputProcessor"]))
  (MapSelectionGameInputProcessor.jinit_4 this _gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex)
  this)

(define MapSelectionGameInputProcessor_MapSelectionRunnable%
  (class ABRunnable%
    (super-new)
    (field [f_inputProcessor JR.null])
    (define/override (jm_run_0)
    (let ([_track JR.null][_wave JR.null][_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
            (with-handlers ([(lambda (jerror) #t) (lambda (_e)
                (send this jm_setRunning_1 #f)
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (send _logUtil jm_put_4 (get-field f_EXCEPTION _commonStrings) this (get-field f_RUN _commonStrings) _e))])
                (send this jm_setRunning_1 #t)
                (send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_add_1 (SelectSound.jm_getInstance_0))
                (set! _track (JR.i32 (+ (JR.className (JR.className (get-field f_preGameSelectorPaintable (get-field f_inputProcessor this)))) 1)))
                (set! _wave (JR.className (get-field f_raceTrackGeographicMapInterfaceFactoryInterface (get-field f_inputProcessor this))))
                (JR.className (JR.className (JR.className (get-field f_gameCanvas (get-field f_inputProcessor this)))))
                (JR.className (get-field f_gameCanvas (get-field f_inputProcessor this)))
                (send (GameKeyEventHandler.jm_getInstance_0) jm_removeListener_1 (send (get-field f_inputProcessor this) jm_getPlayerGameInput_0))
                (send this jm_setRunning_1 #f)))))))
(define (MapSelectionGameInputProcessor_MapSelectionRunnable.jclassValue) MapSelectionGameInputProcessor_MapSelectionRunnable%)

(JR.registerClass! MapSelectionGameInputProcessor_MapSelectionRunnable% ABRunnable% #f)

(define (MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_1 this _inputProcessor)
  (ABRunnable.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (set-field! f_inputProcessor this _inputProcessor))))
(define (MapSelectionGameInputProcessor_MapSelectionRunnable.jnew_1 _inputProcessor)
  (JR.clinitChain ABRunnable%)
  (define this (new MapSelectionGameInputProcessor_MapSelectionRunnable% [jclass "MapSelectionGameInputProcessor_MapSelectionRunnable"]))
  (MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_1 this _inputProcessor)
  this)




