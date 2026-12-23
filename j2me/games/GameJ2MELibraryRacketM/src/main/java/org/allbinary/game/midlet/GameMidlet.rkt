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
;; package org.allbinary.game.midlet

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Enumeration.rkt"
  "../../../../javax/microedition/lcdui/Canvas.rkt"
  "../../../../javax/microedition/lcdui/CommandListener.rkt"
  "../../../../org/allbinary/midlet/ProgressMidlet.rkt"
  "../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/NullCanvas.rkt" (NullCanvas.jstatic_NULL_CANVAS)])
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/business/advertisement/GameAdStateFactory.rkt" (GameAdStateFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/canvas/FullScreenUtil.rkt" (FullScreenUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/canvas/GameStatisticsFactory.rkt" (GameStatisticsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/debug/DebugFactory.rkt" (DebugFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GameInfo.rkt" (GameInfo.jnew_5)])
(lazy-require ["../../../../org/allbinary/game/GameMode.rkt" (GameMode.jstatic_SERVER)])
(lazy-require ["../../../../org/allbinary/game/GameStrings.rkt" (GameStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GameTypeFactory.rkt" (GameTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/PlayerTypesFactory.rkt" (PlayerTypesFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameOptionsForm.rkt" (GameOptionsForm.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameOptionsFormFactory.rkt" (GameOptionsFormFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/InGameFeatures.rkt" (InGameFeatures.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/InGameOptionsForm.rkt" (InGameOptionsForm.jstatic_DISPLAY InGameOptionsForm.jstatic_DEFAULT)])
(lazy-require ["../../../../org/allbinary/game/configuration/InGameOptionsFormFactory.rkt" (InGameOptionsFormFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/LoadGameForm.rkt" (LoadGameForm.jnew_4)])
(lazy-require ["../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener.rkt" (ChangedGameFeatureListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/event/GameFeatureEventHandler.rkt" (GameFeatureEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFormUtil.rkt" (GameFeatureFormUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/MainFeatureFactory.rkt" (MainFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/GamePersistanceSingleton.rkt" (GamePersistanceSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/BasicPaintablesCanvas.rkt" (BasicPaintablesCanvas.jnew_4)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/DemoCanvas.rkt" (DemoCanvas.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/GameEventHandlerUtil.rkt" (GameEventHandlerUtil.jm_removeAllListeners_0)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/GameInputMappingCanvas.rkt" (GameInputMappingCanvas.jnew_4 GameInputMappingCanvas.jstatic_DEFAULT GameInputMappingCanvas.jstatic_DISPLAY GameInputMappingCanvas.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/GameInputMappingInstructionsCanvas.rkt" (GameInputMappingInstructionsCanvas.jnew_2 GameInputMappingInstructionsCanvas.jstatic_DISPLAY GameInputMappingInstructionsCanvas.jstatic_CLOSE)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/NullGameCanvasRunnable.rkt" (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)])
(lazy-require ["../../../../org/allbinary/game/input/TextNotificationUtil.rkt" (TextNotificationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jnew_3)])
(lazy-require ["../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/score/HighScoreCommands.rkt" (HighScoreCommands.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/score/HighScoreCommandsFactory.rkt" (HighScoreCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/score/displayable/HighScoreTextBox.rkt" (HighScoreTextBox.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/score/displayable/HighScoreUtil.rkt" (HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND)])
(lazy-require ["../../../../org/allbinary/game/score/displayable/HighScoresCanvas.rkt" (HighScoresCanvas.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/state/GameStateFactory.rkt" (GameStateFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/ResizableListenerHandler.rkt" (ResizableListenerHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/ColorChangeEventHandler.rkt" (ColorChangeEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory.rkt" (MyCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/screen/AboutCommandProcessor.rkt" (AboutCommandProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/screen/AboutPaintableFactory.rkt" (AboutPaintableFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/screen/CommandForm.rkt" (CommandForm.jm_getNullCommandForm_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/screen/WebCommandProcessor.rkt" (WebCommandProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/AllBinarySensorManager.rkt" (AllBinarySensorManager.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/event/VirtualKeyboardEventHandler.rkt" (VirtualKeyboardEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.rkt" (BasicMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/system/security/licensing/InApplicationPurchaseFactory.rkt" (InApplicationPurchaseFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/system/security/licensing/LockableFeatureFactory.rkt" (LockableFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/AllBinaryMediaManager.rkt" (AllBinaryMediaManager.jm_setMuted_1)])
(lazy-require ["../../../../org/allbinary/midlet/MidletStrings.rkt" (MidletStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/NullThread.rkt" (NullThread.jstatic_NULL_THREAD)])
(lazy-require ["../../../../org/allbinary/thread/ThreadFactoryUtil.rkt" (ThreadFactoryUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/ThreadUtil.rkt" (ThreadUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../org/allbinary/util/EnumerationUtil.rkt" (EnumerationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./GameMidletStateFactory.rkt" (GameMidletStateFactory.jm_getInstance_0)])
(lazy-require ["./GameMidletEventHandler.rkt" (GameMidletEventHandler.jm_getInstance_0)])
(lazy-require ["./DemoGameMidletEvent.rkt" (DemoGameMidletEvent.jnew_2)])
(lazy-require ["./DemoGameMidletStateFactory.rkt" (DemoGameMidletStateFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/midlet/ProgressMidlet.rkt"))

(define GameMidlet%
  (class ProgressMidlet%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.GameMidlet")
    (field [f_enumerationUtil JR.null])
    (field [f_basicColorFactory JR.null])
    (field [f_features JR.null])
    (field [f_midletStrings JR.null])
    (field [f_myCommandsFactory JR.null])
    (field [f_gameStrings JR.null])
    (field [f_gameAdStateFactory JR.null])
    (field [f_gameStateFactory JR.null])
    (field [f_tsUtil JR.null])
    (field [f_DISPLAYABLE JR.null])
    (field [f_COMMAND_NAME JR.null])
    (field [f_NO_COMMAND JR.null])
    (field [f_NO_DISPLAYABLE JR.null])
    (field [f_COMMAND_ACTION JR.null])
    (field [f_PAUSE_APP_BACKGROUND JR.null])
    (field [f_UN_PAUSE_APP_BACKGROUND JR.null])
    (field [f_aboutCommandProcessor JR.null])
    (field [f_webCommandProcessor JR.null])
    (field [f_gameMidletStateFactory JR.null])
    (field [f_gameStartTimeHelper JR.null])
    (field [f_fullScreenUtil JR.null])
    (field [f_debugInterface JR.null])
    (field [f_allbinaryGameCanvasRunnableInterface JR.null])
    (field [f_thread JR.null])
    (field [f_loadGameForm JR.null])
    (field [f_isFullScreen #f])
    (field [f_resized #f])
    (field [f_startedBefore #f])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setDemo_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_createGame_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_mediaShutdown_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_stopAll_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_pauseApp_0)
    (let ([_gameAdState JR.null])
      (let/ec jreturn
        (JR.send this jm_pauseAppBackground_1 #t)
        (set! _gameAdState (JR.send (JR.get-field f_gameAdStateFactory this) jm_getCurrentInstance_0))
        (JR.send (JR.send _gameAdState jm_getAdvertisements_0) jm_stopAll_0))))
    (define/public (jm_pauseAppBackground_1 _background)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PAUSE_APP_BACKGROUND this))
        (if (not (eq? (JR.get-field f_allbinaryGameCanvasRunnableInterface this) (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))
            (begin
            (JR.send (JR.get-field f_allbinaryGameCanvasRunnableInterface this) jm_pause_0))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "<<<<<< Null" this (JR.get-field f_PAUSE_APP_BACKGROUND this))))
        (JR.send (AllBinarySensorManager.jm_getInstance_0) jm_shutdown_0))))
    (define/public (jm_unPauseApp_0)
    (let ([_gameAdState JR.null])
      (let/ec jreturn
        (JR.send this jm_unPauseAppBackground_1 #t)
        (set! _gameAdState (JR.send (JR.get-field f_gameAdStateFactory this) jm_getCurrentInstance_0))
        (JR.send (JR.send _gameAdState jm_getAdvertisements_0) jm_startAll_0))))
    (define/public (jm_unPauseAppBackground_1 _background)
    (let ([_gameCanvasRunnableInterface JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_UN_PAUSE_APP_BACKGROUND this))
        (JR.send (AllBinarySensorManager.jm_getInstance_0) jm_init_0)
        (set! _gameCanvasRunnableInterface (JR.get-field f_allbinaryGameCanvasRunnableInterface this))
        (if (not (eq? _gameCanvasRunnableInterface (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))
            (begin
            (JR.send _gameCanvasRunnableInterface jm_unPause_0))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "<<<<<< Null" this (JR.get-field f_UN_PAUSE_APP_BACKGROUND this)))))))
    (define/override (jm_destroyAppInRunnable_2 _unconditional _isProgress)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (when _isProgress
            (begin
            (JR.send _progressCanvas jm_start_0)
            (JR.send this jm_commandAction_2 (JR.get-field f_SET_DISPLAYABLE (JR.get-field f_myCommandsFactory this)) _progressCanvas)))
        (JR.send this jm_destroyApp_1 _unconditional)
        (when _isProgress
            (begin
            (JR.send _progressCanvas jm_end_0))))))
    (define/override (jm_destroyApp_1 _unconditional)
    (let ([_METHOD_NAME JR.null][_gameAdState JR.null])
      (let/ec jreturn
        (set! _METHOD_NAME "GameMidlet::destroyApp")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this _METHOD_NAME _e)))])
            (PreLogUtil.jm_put_3 (JR.send (GameStatisticsFactory.jm_getInstance_0) jm_toString_0) this _METHOD_NAME)
            (set! _gameAdState (JR.send (JR.get-field f_gameAdStateFactory this) jm_getCurrentInstance_0))
            (JR.send (JR.send _gameAdState jm_getAdvertisements_0) jm_stopAll_0)
            (if (not (JR.send this jm_isDestroyed_0))
                (begin
                (JR.send this jm_stopGameCanvasRunnableInterface_0)
                (JR.send this jm_setGameCanvasRunnableInterface_1 (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE))
                (JR.send this jm_mediaShutdown_0))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Midlet Managment Error: Midlet Should Only Be Destroyed Once" this _METHOD_NAME)))
            (super jm_destroyApp_1 #t)
            (PreLogUtil.jm_put_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this _METHOD_NAME))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this _METHOD_NAME))))
    (define/override (jm_startApp_0)
    (let ([_gameAdState JR.null][_START_APP JR.null][_gameCanvasRunnableInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "startApp" _e)
            (JR.send this jm_destroyApp_1 #f)
            (JR.send this jm_notifyDestroyed_0)))])
            (set! _gameAdState (JR.send (JR.get-field f_gameAdStateFactory this) jm_getCurrentInstance_0))
            (JR.send (JR.send _gameAdState jm_getAdvertisements_0) jm_startAll_0)
            (set! _START_APP "startApp")
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this _START_APP)
            (set! _gameCanvasRunnableInterface (JR.get-field f_allbinaryGameCanvasRunnableInterface this))
            (if (eq? _gameCanvasRunnableInterface (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE))
                (begin
                (JR.send (JR.get-field f_gameMidletStateFactory this) jm_setCurrentGameState_1 (JR.get-field f_NO_GAME_STATE (JR.get-field f_gameStateFactory this)))
                (JR.send this jm_setDemo_0))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "GameCanvasRunnableInterface is available" this _START_APP)
                (if (eq? _gameCanvasRunnableInterface (JR.send this jm_getCurrentDisplayable_0))
                    (begin
                    (JR.send this jm_unPauseAppBackground_1 #f))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "GameCanvasRunnableInterface is not current displayable" this _START_APP)))))))))
    (define/override (jm_commandAction_2 _command _displayable)
    (let ([_displayableAsString JR.null][_label JR.null][_gameCommandsFactory JR.null][_allbinaryGameCanvasRunnableInterface JR.null][_gameCanvasRunnableInterface JR.null][_mainFeatureFactory JR.null][_isFullScreen JR.null][_virtualKeyboardEventHandler JR.null][_highScoreTextBox JR.null][_keyValuePersistance JR.null][_loadGameForm JR.null][_index JR.null][_menuListener JR.null][_layerManager JR.null][_stringBuffer JR.null][_inGameOptionsForm JR.null][_progressCanvas JR.null][_inGameOptionsFormFactory JR.null][_tempDisplayable JR.null][_gameInputMappingCanvas JR.null][_highScoresCanvas JR.null][_gameCanvas JR.null][_inApplicationPurchaseFactory JR.null][_list JR.null][_lockableFeature JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this))) jm_append_1 (JR.send _command jm_getLabel_0)) jm_toString_0) this (JR.get-field f_COMMAND_ACTION (JR.get-field f_midletStrings this)) _e)
            (when (not (eq? _command (JR.get-field f_EXIT_COMMAND (GameCommandsFactory.jm_getInstance_0))))
                (begin
                (JR.send this jm_exitProgress_1 #f)))))])
            (set! _displayableAsString (JR.get-field f_NO_DISPLAYABLE this))
            (when (not (JR.null? _displayable))
                (begin
                (set! _displayableAsString (JR.send _displayable jm_toString_0))))
            (set! _label (JR.get-field f_NO_COMMAND this))
            (when (not (JR.null? _command))
                (begin
                (set! _label (JR.send _command jm_getLabel_0))))
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_COMMAND_NAME this)) jm_append_1 _label) jm_append_1 (JR.get-field f_DISPLAYABLE this)) jm_append_1 _displayableAsString) jm_toString_0) this (JR.get-field f_COMMAND_ACTION this))
            (set! _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
            (set! _allbinaryGameCanvasRunnableInterface (JR.get-field f_allbinaryGameCanvasRunnableInterface this))
            (set! _gameCanvasRunnableInterface _allbinaryGameCanvasRunnableInterface)
            (if (eq? _command (JR.get-field f_SHOW_GAME_CANVAS _gameCommandsFactory))
                (begin
                (when (and (not (eq? (JR.send (JR.send this jm_getDisplay_0) jm_getCurrent_0) _gameCanvasRunnableInterface)) (not (= (JR.send _allbinaryGameCanvasRunnableInterface jm_getType_0) (JR.send (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE) jm_getType_0))))
                    (begin
                    (JR.send this jm_setDisplay_1 _gameCanvasRunnableInterface)))
                (JR.send this jm_unPauseAppBackground_1 #f))
                (if (eq? _command (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS _gameCommandsFactory))
                (begin
                (set! _menuListener _displayable)
                (JR.send _menuListener jm_close_0)
                (JR.send this jm_setDisplay_1 _gameCanvasRunnableInterface)
                (JR.send this jm_unPauseAppBackground_1 #f))
                (if (eq? _command (JR.get-field f_EXIT_COMMAND _gameCommandsFactory))
                (begin
                (when (= (JR.send (JR.send (GameMidletEventHandler.jm_getInstance_0) jm_getEventListenerInterfaceListP_0) jm_size_0) 0)
                    (begin
                    (JR.send this jm_exitProgress_1 #t)))
                (JR.send (GameMidletEventHandler.jm_getInstance_0) jm_fireEvent_1 (DemoGameMidletEvent.jnew_2 this (JR.get-field f_NONE (DemoGameMidletStateFactory.jm_getInstance_0)))))
                (if (eq? _command (JR.get-field f_EXIT_WITHOUT_PROGRESS_COMMAND _gameCommandsFactory))
                (begin
                (JR.send this jm_exitProgress_1 #f))
                (if (or (or (eq? _command (JR.get-field f_START_COMMAND _gameCommandsFactory)) (eq? _command (JR.get-field f_RESTART_COMMAND _gameCommandsFactory))) (eq? _command (JR.get-field f_CONTINUE_COMMAND _gameCommandsFactory)))
                (begin
                (if (or (not (eq? (JR.send (JR.get-field f_gameMidletStateFactory this) jm_getCurrentGameState_0) (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))) (eq? _command (JR.get-field f_RESTART_COMMAND _gameCommandsFactory)))
                    (begin
                    (if (JR.send (JR.get-field f_gameStartTimeHelper this) jm_isTimeTNT_0)
                        (begin
                        (if (and (eq? _command (JR.get-field f_START_COMMAND _gameCommandsFactory)) (JR.send this jm_isDemoLoading_0))
                            (begin
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Trying to Start Game Before Loading Complete" this (JR.get-field f_COMMAND_ACTION (JR.get-field f_midletStrings this))))
                            (begin
                            (JR.set-field! f_startedBefore this #t)
                            (JR.send this jm_createGame_0)
                            (JR.send (JR.get-field f_gameMidletStateFactory this) jm_setCurrentGameState_1 (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this))))))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting Game Too Often" this (JR.get-field f_COMMAND_ACTION (JR.get-field f_midletStrings this))))))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Already in playing state" this (JR.get-field f_COMMAND_ACTION this)))))
                (if (eq? _command (JR.get-field f_BUY_COMMAND _gameCommandsFactory))
                (begin
                (set! _inApplicationPurchaseFactory (InApplicationPurchaseFactory.jm_getInstance_0))
                (set! _list (JR.send (LockableFeatureFactory.jm_getInstance_0) jm_getList_0))
                (set! _lockableFeature (JR.send _list jm_get_1 0))
                (if (and (> (JR.send _list jm_size_0) 0) (not (JR.send _inApplicationPurchaseFactory jm_isPurchased_1 _lockableFeature)))
                    (begin
                    (JR.send _inApplicationPurchaseFactory jm_purchase_1 _lockableFeature))
                    (begin
                    (JR.send (TextNotificationUtil.jm_getInstance_0) jm_fireSuccess_1 "Already Purchased"))))
                (if (eq? _command (JR.get-field f_QUIT_COMMAND _gameCommandsFactory))
                (begin
                (when (JR.send (JR.get-field f_gameStartTimeHelper this) jm_isTimeTNT_0)
                    (begin
                    (when (is-a? _displayable (HighScoreTextBox.jclassValue))
                        (begin
                        (set! _menuListener _displayable)
                        (JR.send _menuListener jm_close_0)))
                    (JR.send this jm_stopGameCanvasRunnableInterface_0)
                    (JR.send (JR.get-field f_gameMidletStateFactory this) jm_setCurrentGameState_1 (JR.get-field f_NO_GAME_STATE (JR.get-field f_gameStateFactory this)))
                    (JR.send this jm_setDemo_0))))
                (if (eq? _command (JR.get-field f_RESUME_COMMAND (JR.get-field f_myCommandsFactory this)))
                (begin
                (JR.send this jm_unPauseAppBackground_1 #f))
                (if (eq? _command (JR.get-field f_PAUSE_COMMAND (JR.get-field f_myCommandsFactory this)))
                (begin
                (JR.send this jm_pauseAppBackground_1 #f))
                (if (eq? _command (JR.get-field f_SET_DISPLAYABLE (JR.get-field f_myCommandsFactory this)))
                (begin
                (JR.send this jm_pauseAppBackground_1 #f)
                (JR.send this jm_setDisplay_1 _displayable))
                (if (eq? _command (JR.get-field f_SET_MENU_DISPLAYABLE _gameCommandsFactory))
                (begin
                (JR.send this jm_pauseAppBackground_1 #f)
                (set! _menuListener _displayable)
                (JR.send _menuListener jm_open_0)
                (JR.send this jm_setDisplay_1 _displayable))
                (if (eq? _command (JR.get-field f_START_TRACE _gameCommandsFactory))
                (begin
                (JR.send (JR.get-field f_debugInterface this) jm_start_0)
                (set! _gameCanvas _allbinaryGameCanvasRunnableInterface)
                (JR.send _gameCanvas jm_addCommand_1 (JR.get-field f_STOP_TRACE _gameCommandsFactory))
                (JR.send _gameCanvas jm_removeCommand_1 (JR.get-field f_START_TRACE _gameCommandsFactory)))
                (if (eq? _command (JR.get-field f_STOP_TRACE _gameCommandsFactory))
                (begin
                (JR.send this jm_pauseAppBackground_1 #f)
                (JR.send (JR.get-field f_debugInterface this) jm_stop_0)
                (JR.send this jm_unPauseAppBackground_1 #f)
                (set! _gameCanvas _allbinaryGameCanvasRunnableInterface)
                (JR.send _gameCanvas jm_addCommand_1 (JR.get-field f_START_TRACE _gameCommandsFactory))
                (JR.send _gameCanvas jm_removeCommand_1 (JR.get-field f_STOP_TRACE _gameCommandsFactory)))
                (if (eq? _command (JR.get-field f_DEFAULT_OPTIONS _gameCommandsFactory))
                (begin
                (set! _tempDisplayable _displayable)
                (when (is-a? _tempDisplayable (GameOptionsForm.jclassValue))
                    (begin
                    (JR.send (GameFeatureFormUtil.jm_getInstance_0) jm_setDefault_1 _tempDisplayable))))
                (if (eq? _command (GameInputMappingInstructionsCanvas.jstatic_DISPLAY))
                (begin
                (set! _tempDisplayable _displayable)
                (when (is-a? _tempDisplayable (GameInputMappingCanvas.jclassValue))
                    (begin
                    (set! _gameInputMappingCanvas _tempDisplayable)
                    (JR.send _gameInputMappingCanvas jm_update_0)))
                (JR.send this jm_commandAction_2 (JR.get-field f_SET_MENU_DISPLAYABLE _gameCommandsFactory) (JR.send this jm_getInputMappingInstructionsCanvas_0)))
                (if (JR.send (HighScoreCommandsFactory.jm_getInstance_0) jm_isHighScoreCommand_1 _command)
                (begin
                (set! _tempDisplayable _displayable)
                (when (is-a? _tempDisplayable (HighScoresCanvas.jclassValue))
                    (begin
                    (set! _highScoresCanvas _tempDisplayable)
                    (JR.send _highScoresCanvas jm_updateCommand_1 _command))))
                (if (eq? _command (JR.get-field f_DISPLAY (HighScoreCommands.jm_getInstance_0)))
                (begin
                (JR.send this jm_commandAction_2 (JR.get-field f_SET_MENU_DISPLAYABLE _gameCommandsFactory) (JR.send this jm_createHighScoresCanvas_0)))
                (if (eq? _command (GameInputMappingInstructionsCanvas.jstatic_CLOSE))
                (begin
                (set! _menuListener _displayable)
                (JR.send _menuListener jm_close_0)
                (JR.send this jm_commandAction_2 (GameInputMappingCanvas.jstatic_DISPLAY) (NullCanvas.jstatic_NULL_CANVAS)))
                (if (eq? _command (GameInputMappingCanvas.jstatic_DISPLAY))
                (begin
                (when (J2MEUtil.jm_isHTML_0)
                    (begin
                    (JR.send this jm_pauseAppBackground_1 #f)))
                (JR.send this jm_commandAction_2 (JR.get-field f_SET_MENU_DISPLAYABLE _gameCommandsFactory) (JR.send this jm_getInputMappingCanvas_0)))
                (if (eq? _command (GameInputMappingCanvas.jstatic_DEFAULT))
                (begin
                (set! _tempDisplayable _displayable)
                (when (is-a? _tempDisplayable (GameInputMappingCanvas.jclassValue))
                    (begin
                    (set! _gameInputMappingCanvas _tempDisplayable)
                    (JR.send _gameInputMappingCanvas jm_setDefault_0))))
                (if (eq? _command (InGameOptionsForm.jstatic_DISPLAY))
                (begin
                (JR.send this jm_pauseAppBackground_1 #f)
                (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (JR.send _progressCanvas jm_addNormalPortion_2 50 "In Game Options")
                (set! _layerManager (JR.send this jm_createGameLayerManager_0))
                (set! _inGameOptionsFormFactory (InGameOptionsFormFactory.jm_getInstance_0))
                (JR.send _inGameOptionsFormFactory jm_init_5 this (InGameFeatures.jnew_0) "Options In Game" (JR.send _layerManager jm_getBackgroundBasicColor_0) (JR.send _layerManager jm_getForegroundBasicColor_0))
                (set! _inGameOptionsForm (JR.send _inGameOptionsFormFactory jm_get_0))
                (JR.send _inGameOptionsForm jm_setItemStateListener_1 _allbinaryGameCanvasRunnableInterface)
                (JR.send this jm_commandAction_2 (JR.get-field f_SET_MENU_DISPLAYABLE _gameCommandsFactory) _inGameOptionsForm))
                (if (eq? _command (InGameOptionsForm.jstatic_DEFAULT))
                (begin
                (set! _inGameOptionsForm (JR.send (InGameOptionsFormFactory.jm_getInstance_0) jm_get_0))
                (JR.send (GameFeatureFormUtil.jm_getInstance_0) jm_setDefault_1 _inGameOptionsForm))
                (if (eq? _command (JR.get-field f_DISPLAY_OPTIONS _gameCommandsFactory))
                (begin
                (AllBinaryMediaManager.jm_setMuted_1 #t)
                (JR.send this jm_stopAll_0)
                (set! _mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
                (JR.set-field! f_isFullScreen this (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_FULL_SCREEN _mainFeatureFactory)))
                (JR.send (ResizableListenerHandler.jm_getInstance_0) jm_fireEvent_1 #t)
                (JR.send this jm_setResized_1 #f)
                (JR.send this jm_commandAction_2 (JR.get-field f_SET_MENU_DISPLAYABLE _gameCommandsFactory) (JR.send this jm_getGameOptionsForm_0)))
                (if (eq? _command (JR.get-field f_CLOSE_OPTIONS _gameCommandsFactory))
                (begin
                (JR.send (ResizableListenerHandler.jm_getInstance_0) jm_fireEvent_1 #f)
                (JR.send this jm_commandAction_2 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS _gameCommandsFactory) _displayable)
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Close isFullScreen/change: ")
                (JR.send _stringBuffer jm_appendboolean_1 (JR.get-field f_isFullScreen this))
                (JR.send _stringBuffer jm_appendboolean_1 (JR.send (JR.get-field f_fullScreenUtil this) jm_isScreenChange_1 (JR.get-field f_isFullScreen this)))
                (JR.send _stringBuffer jm_append_1 " isResized: ")
                (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isResized_0))
                (PreLogUtil.jm_put_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_COMMAND_ACTION this))
                (when (or (JR.send this jm_isResized_0) (JR.send (JR.get-field f_fullScreenUtil this) jm_isScreenChange_1 (JR.get-field f_isFullScreen this)))
                    (begin
                    (JR.send this jm_updateFullScreen_0)))
                (AllBinaryMediaManager.jm_setMuted_1 #f))
                (if (eq? _command (JR.get-field f_DISPLAY_LOAD_FORM _gameCommandsFactory))
                (begin
                (JR.send this jm_pauseAppBackground_1 #f)
                (set! _keyValuePersistance (GamePersistanceSingleton.jm_getInstance_0))
                (JR.send _keyValuePersistance jm_clear_0)
                (JR.send _keyValuePersistance jm_loadAll_1 (JR.get-field f_abeClientInformation this))
                (if (eq? (JR.send this jm_getLoadGameForm_0) (CommandForm.jm_getNullCommandForm_0))
                    (begin
                    (set! _layerManager (JR.send this jm_createGameLayerManager_0))
                    (JR.send this jm_setLoadGameForm_1 (LoadGameForm.jnew_4 this "Load Game" (JR.send _layerManager jm_getBackgroundBasicColor_0) (JR.send _layerManager jm_getForegroundBasicColor_0))))
                    (begin
                    (JR.send (JR.send this jm_getLoadGameForm_0) jm_update_0)))
                (JR.send this jm_commandAction_2 (JR.get-field f_SET_MENU_DISPLAYABLE _gameCommandsFactory) (JR.send this jm_getLoadGameForm_0)))
                (if (eq? _command (JR.get-field f_LOAD_FILE _gameCommandsFactory))
                (begin
                (set! _loadGameForm (JR.send this jm_getLoadGameForm_0))
                (set! _index (JR.send _loadGameForm jm_getSelectedId_0))
                (when (not (= _index (JR.i32 (- 1))))
                    (begin
                    (set! _keyValuePersistance (GamePersistanceSingleton.jm_getInstance_0))
                    (JR.send this jm_setStartStateHashtable_1 (JR.send _keyValuePersistance jm_get_1 _index))
                    (set! _menuListener (JR.send this jm_getLoadGameForm_0))
                    (JR.send _menuListener jm_close_0)
                    (PreLogUtil.jm_put_3 (JR.send (BasicMotionGesturesHandler.jm_getInstance_0) jm_toString_0) this (JR.get-field f_COMMAND_ACTION this))
                    (JR.send this jm_commandAction_2 (JR.get-field f_START_COMMAND _gameCommandsFactory) (NullCanvas.jstatic_NULL_CANVAS))
                    (PreLogUtil.jm_put_3 (JR.send (BasicMotionGesturesHandler.jm_getInstance_0) jm_toString_0) this (JR.get-field f_COMMAND_ACTION this)))))
                (if (eq? _command (JR.get-field f_DELETE_FILE _gameCommandsFactory))
                (begin
                (set! _loadGameForm (JR.send this jm_getLoadGameForm_0))
                (set! _index (JR.send _loadGameForm jm_getSelectedText_0))
                (when (not (= _index (JR.i32 (- 1))))
                    (begin
                    (set! _keyValuePersistance (GamePersistanceSingleton.jm_getInstance_0))
                    (JR.send _keyValuePersistance jm_delete_2 (JR.get-field f_abeClientInformation this) _index)
                    (JR.send _keyValuePersistance jm_clear_0)
                    (JR.send _keyValuePersistance jm_loadAllSize_2 (JR.get-field f_abeClientInformation this) 1)
                    (JR.send (JR.send this jm_getLoadGameForm_0) jm_update_0))))
                (if (eq? _command (JR.get-field f_SAVE _gameCommandsFactory))
                (begin
                (set! _keyValuePersistance (GamePersistanceSingleton.jm_getInstance_0))
                (JR.send this jm_pauseAppBackground_1 #f)
                (JR.send _keyValuePersistance jm_save_2 (JR.get-field f_abeClientInformation this) (JR.send this jm_getCurrentStateHashtable_0))
                (JR.send this jm_unPauseAppBackground_1 #f))
                (if (eq? _command (HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Submitted Score" this (JR.get-field f_COMMAND_ACTION this))
                (when (is-a? _displayable (HighScoreTextBox.jclassValue))
                    (begin
                    (set! _highScoreTextBox _displayable)
                    (JR.set-field! f_submitted _highScoreTextBox #t)))
                (JR.send _allbinaryGameCanvasRunnableInterface jm_setHighScoreSubmitted_1 #t)
                (JR.send this jm_commandAction_2 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS _gameCommandsFactory) _displayable))
                (if (eq? _command (JR.get-field f_DISPLAY_ABOUT _gameCommandsFactory))
                (begin
                (JR.send (JR.get-field f_aboutCommandProcessor this) jm_process_3 this (JR.get-field f_SET_MENU_DISPLAYABLE _gameCommandsFactory) (JR.send this jm_getAboutCanvas_0)))
                (if (eq? _command (JR.get-field f_OPEN_WEB_URL _gameCommandsFactory))
                (begin
                (JR.send (JR.get-field f_webCommandProcessor this) jm_process_3 this (JR.get-field f_OPEN_WEB_URL _gameCommandsFactory) (NullCanvas.jstatic_NULL_CANVAS)))
                (if (eq? _command (JR.get-field f_TOGGLE_KEYBOARD _gameCommandsFactory))
                (begin
                (set! _virtualKeyboardEventHandler (VirtualKeyboardEventHandler.jm_getInstance_0))
                (JR.send _virtualKeyboardEventHandler jm_fireEvent_1 (JR.get-field f_SHOW_EVENT _virtualKeyboardEventHandler)))
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (JR.send _command jm_getLabel_0) (JR.send (JR.get-field f_TOGGLE_FULLSCREEN _gameCommandsFactory) jm_getLabel_0)) 0)
                (begin
                (set! _mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
                (set! _isFullScreen (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_FULL_SCREEN _mainFeatureFactory)))
                (if _isFullScreen
                    (begin
                    (JR.send (JR.get-field f_features this) jm_removeDefault_1 (JR.get-field f_FULL_SCREEN _mainFeatureFactory)))
                    (begin
                    (JR.send (JR.get-field f_features this) jm_addDefault_1 (JR.get-field f_FULL_SCREEN _mainFeatureFactory))))
                (JR.send this jm_updateFullScreen_0)))))))))))))))))))))))))))))))))))))))
    (define/public (jm_updateFullScreen_0)
    (let ([_mainFeatureFactory JR.null][_isFullScreen JR.null][_displayable JR.null][_canvas JR.null])
      (let/ec jreturn
        (set! _mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
        (set! _isFullScreen (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_FULL_SCREEN _mainFeatureFactory)))
        (set! _displayable (JR.send (JR.send this jm_getDisplay_0) jm_getCurrent_0))
        (when (is-a? _displayable Canvas%)
            (begin
            (set! _canvas _displayable)
            (JR.send _canvas jm_setFullScreenMode_1 _isFullScreen))))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_getInputMappingInstructionsCanvas_0)
    (let ()
      (let/ec jreturn
        (jreturn (GameInputMappingInstructionsCanvas.jnew_2 this (JR.send this jm_createGameLayerManager_0))))))
    (define/public (jm_getInputMappingCanvas_0)
    (let ()
      (let/ec jreturn
        (jreturn (GameInputMappingCanvas.jnew_4 (JR.get-field f_abeClientInformation this) this (JR.send this jm_createGameLayerManager_0) (JR.send this jm_getHelpPaintable_0))))))
    (define/public (jm_getAboutCanvas_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicPaintablesCanvas.jnew_4 this (JR.get-field f_ABOUT (CanvasStrings.jm_getInstance_0)) (JR.send this jm_createGameLayerManager_0) (JR.get-field f_paintableArray (AboutPaintableFactory.jm_getInstance_0)))))))
    (define/public (jm_getHelpPaintable_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_createHighScoresCanvas_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_startGameCanvasRunnableInterface_0)
    (let ([_threadFactoryUtil JR.null])
      (let/ec jreturn
        (set! _threadFactoryUtil (ThreadFactoryUtil.jm_getInstance_0))
        (JR.set-field! f_thread this (JR.send _threadFactoryUtil jm_getInstanceGameCanvasRunnable_1 (JR.get-field f_allbinaryGameCanvasRunnableInterface this)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Thread Priority: ") jm_appendint_1 (JR.send (JR.get-field f_thread this) jm_getPriority_0)) jm_toString_0) this "startGameCanvasRunnableInterface")
        (JR.send (JR.get-field f_allbinaryGameCanvasRunnableInterface this) jm_setThread_1 (JR.get-field f_thread this))
        (JR.send _threadFactoryUtil jm_start_1 (JR.get-field f_thread this)))))
    (define/public (jm_stopGameCanvasRunnableInterface_0)
    (let ([_gameCanvasRunnableInterface JR.null][_progressCanvas JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE (JR.get-field f_gameStrings this)))
        (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_removeAllListeners_0)
        (JR.send (ColorChangeEventHandler.jm_getInstance_0) jm_removeAllListeners_0)
        (GameEventHandlerUtil.jm_removeAllListeners_0)
        (set! _gameCanvasRunnableInterface (JR.get-field f_allbinaryGameCanvasRunnableInterface this))
        (if (not (eq? _gameCanvasRunnableInterface (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Set Running False: ") jm_append_1 (JR.send _gameCanvasRunnableInterface jm_toString_0)) jm_toString_0) this (JR.get-field f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE (JR.get-field f_gameStrings this)))
            (JR.send _gameCanvasRunnableInterface jm_setRunning_1 #f))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "StopGame - Could Not Stop" this (JR.get-field f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE (JR.get-field f_gameStrings this)))))
        (JR.send (ThreadUtil.jm_getInstance_0) jm_join_1 (JR.get-field f_thread this))
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (if (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_LOAD_ALL (MainFeatureFactory.jm_getInstance_0)))
            (begin
            (JR.send _progressCanvas jm_addNormalPortion_2 50 "Stopped Game Runnable"))
            (begin
            (JR.send _progressCanvas jm_addNormalPortion_2 50 "Stopped Main Runnable")))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE (JR.get-field f_gameStrings this))))))
    (define/public (jm_getGameCanvasRunnableInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_allbinaryGameCanvasRunnableInterface this)))))
    (define/public (jm_setGameCanvasRunnableInterface_1 _gameCanvasRunnableInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allbinaryGameCanvasRunnableInterface this _gameCanvasRunnableInterface))))
    (define/public (jm_createGameLayerManager_0)
    (let ([_gameInfo JR.null])
      (let/ec jreturn
        (set! _gameInfo (GameInfo.jnew_5 (JR.get-field f_SINGLE_PLAYER (GameTypeFactory.jm_getInstance_0)) (GameMode.jstatic_SERVER) (JR.get-field f_PLAYER_TYPE_ONE (PlayerTypesFactory.jm_getInstance_0)) 1 1))
        (jreturn (AllBinaryGameLayerManager.jnew_3 (JR.get-field f_BLACK (JR.get-field f_basicColorFactory this)) (JR.get-field f_WHITE (JR.get-field f_basicColorFactory this)) _gameInfo)))))
    (define/public (jm_getGameOptionsForm_0)
    (let ([_layerManager JR.null])
      (let/ec jreturn
        (set! _layerManager (JR.send this jm_createGameLayerManager_0))
        (jreturn (JR.send (GameOptionsFormFactory.jm_getInstance_0) jm_init_4 this "Game Options" (JR.send _layerManager jm_getBackgroundBasicColor_0) (JR.send _layerManager jm_getForegroundBasicColor_0))))))
    (define/public (jm_save_0)
    (let ([_hashtable JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)))
        (set! _hashtable (JR.send this jm_getCurrentStateHashtable_0))
        (JR.send (GamePersistanceSingleton.jm_getInstance_0) jm_save_2 (JR.get-field f_abeClientInformation this) _hashtable))))
    (define/override (jm_getCurrentStateHashtable_0)
    (let ([_hashtable JR.null][_currentHashtable JR.null][_enumeration JR.null][_key JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getCurrentStateHashtable")
        (set! _hashtable (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
        (when (not (eq? (JR.get-field f_allbinaryGameCanvasRunnableInterface this) (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))
            (begin
            (set! _currentHashtable (JR.send (JR.get-field f_allbinaryGameCanvasRunnableInterface this) jm_getCurrentStateHashtable_0))
            (set! _enumeration (JR.send _currentHashtable jm_keys_0))
            (set! _key JR.null)
            (let/ec jbreak (let jloop () (when (JR.send (JR.get-field f_enumerationUtil this) jm_hasMoreElements_1 _enumeration)
                    (let/ec jcontinue
                (set! _key (JR.send (JR.get-field f_enumerationUtil this) jm_nextElement_1 _enumeration))
                (JR.send _hashtable jm_put_2 _key (JR.send _currentHashtable jm_get_1 _key))) (jloop))))))
        (jreturn _hashtable))))
    (define/public (jm_setLoadGameForm_1 _loadGameForm)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_loadGameForm this _loadGameForm))))
    (define/public (jm_getLoadGameForm_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_loadGameForm this)))))
    (define/public (jm_setResized_1 _resized)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_resized this _resized))))
    (define/public (jm_isResized_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_resized this)))))
    (define/public (jm_isDemoLoading_0)
    (let ([_displayable JR.null][_demoCanvas JR.null])
      (let/ec jreturn
        (when (JR.get-field f_startedBefore this)
            (begin
            (jreturn #f)))
        (set! _displayable (JR.send (JR.send this jm_getDisplay_0) jm_getCurrent_0))
        (when (is-a? _displayable (DemoCanvas.jclassValue))
            (begin
            (set! _demoCanvas _displayable)
            (when (JR.send _demoCanvas jm_isDemoLoading_0)
                (begin
                (jreturn #t)))))
        (jreturn #f))))))
(define (GameMidlet.jclassValue) GameMidlet%)
(JR.registerType "GameMidlet" GameMidlet%)

(JR.registerClass! GameMidlet% ProgressMidlet% #f)

(define (GameMidlet.jinit_1 this _clientInformationFactory)
  (ProgressMidlet.jinit_1 this _clientInformationFactory)
    (set-field! f_enumerationUtil this (EnumerationUtil.jm_getInstance_0))
    (set-field! f_basicColorFactory this (BasicColorFactory.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
    (set-field! f_midletStrings this (MidletStrings.jm_getInstance_0))
    (set-field! f_myCommandsFactory this (MyCommandsFactory.jm_getInstance_0))
    (set-field! f_gameStrings this (GameStrings.jm_getInstance_0))
    (set-field! f_gameAdStateFactory this (GameAdStateFactory.jm_getInstance_0))
    (set-field! f_gameStateFactory this (GameStateFactory.jm_getInstance_0))
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (set-field! f_DISPLAYABLE this " Displayable: ")
    (set-field! f_COMMAND_NAME this "command Name/Label: ")
    (set-field! f_NO_COMMAND this "No Command")
    (set-field! f_NO_DISPLAYABLE this "No Displayable")
    (set-field! f_COMMAND_ACTION this (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "GameMidlet::") jm_append_1 (JR.get-field f_COMMAND_ACTION (JR.get-field f_midletStrings this))) jm_toString_0))
    (set-field! f_PAUSE_APP_BACKGROUND this "pauseAppBackground")
    (set-field! f_UN_PAUSE_APP_BACKGROUND this "unPauseAppBackground")
    (set-field! f_aboutCommandProcessor this (AboutCommandProcessor.jm_getInstance_0))
    (set-field! f_webCommandProcessor this (WebCommandProcessor.jm_getInstance_0))
    (set-field! f_gameMidletStateFactory this (GameMidletStateFactory.jm_getInstance_0))
    (set-field! f_gameStartTimeHelper this (TimeDelayHelper.jnew_1 240))
    (set-field! f_fullScreenUtil this (FullScreenUtil.jm_getInstance_0))
    
    (set-field! f_allbinaryGameCanvasRunnableInterface this (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE))
    (set-field! f_thread this (NullThread.jstatic_NULL_THREAD))
    
    
    
    (set-field! f_startedBefore this #f)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
        (void)
        (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_initWithRange_2 #x291 6)
        (JR.set-field! f_loadGameForm this (CommandForm.jm_getNullCommandForm_0))
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (JR.send _progressCanvas jm_init_1 this)
        (JR.send (GameFeatureEventHandler.jm_getInstance_0) jm_addListenerInterface_1 (ChangedGameFeatureListener.jm_getInstance_0))
        (JR.send (GamePersistanceSingleton.jm_getInstance_0) jm_clear_0)
        (JR.set-field! f_debugInterface this (DebugFactory.jm_getInstance_0))
        (JR.send this jm_init_0))))
(define (GameMidlet.jnew_1 _clientInformationFactory)
  (JR.clinitChain ProgressMidlet%)
  (define this (new GameMidlet% [jclass "GameMidlet"]))
  (GameMidlet.jinit_1 this _clientInformationFactory)
  this)



