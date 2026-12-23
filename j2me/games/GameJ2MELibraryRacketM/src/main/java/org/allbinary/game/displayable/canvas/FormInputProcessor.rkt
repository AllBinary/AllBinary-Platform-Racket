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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/input/InputProcessor.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/PlatformKeyFactory.rkt" (PlatformKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/event/DownKeyEventHandler.rkt" (DownKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/event/GameKeyEventFactory.rkt" (GameKeyEventFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/event/UpGameKeyEventHandler.rkt" (UpGameKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/InputProcessor.rkt"))

(define FormInputProcessor%
  (class InputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.FormInputProcessor")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_gameKeyEventFactory JR.null])
    (field [f_downKeyEventHandler JR.null])
    (field [f_upGameKeyEventHandler JR.null])
    (field [f_inputFactory JR.null])
    (field [f_platformKeyFactory JR.null])
    (field [f_allBinaryGameCanvas JR.null])
    (define/override (jm_keyPressedByDevice_2 _keyCode _deviceId)
    (let ([_input JR.null][_gameKeyEvent JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD_KEY_EVENT (JR.get-field f_gameInputStrings this)) _e)))])
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_KEY_CODE_LABEL (JR.get-field f_inputFactory this))) jm_appendint_1 _keyCode) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.get-field f_DEVICE_ID_LABEL (JR.get-field f_inputFactory this))) jm_appendint_1 _deviceId) jm_toString_0) this (JR.get-field f_KEY_PRESSED (JR.get-field f_gameInputStrings this)))
            (set! _input (JR.send (JR.get-field f_inputFactory this) jm_getInstanceById_1 _keyCode))
            (set! _gameKeyEvent (JR.send (JR.get-field f_gameKeyEventFactory this) jm_getInstanceForInput_2 (JR.get-field f_allBinaryGameCanvas this) _input))
            (JR.send (JR.get-field f_downKeyEventHandler this) jm_fireEventForGameKeyEvent_1 _gameKeyEvent)))))
    (define/override (jm_keyReleasedByDevice_3 _canvas _keyCode _deviceId)
    (let ([_input JR.null][_gameKey JR.null][_gameKeyEventSourceInterface JR.null][_gameKeyEvent JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD_KEY_EVENT (JR.get-field f_gameInputStrings this)) _e)))])
            (set! _input (JR.send (JR.get-field f_inputFactory this) jm_getInstanceById_1 _keyCode))
            (when (JR.send (JR.get-field f_platformKeyFactory this) jm_isEnter_1 _input)
                (begin
                (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_KEY_CODE_LABEL (JR.get-field f_inputFactory this))) jm_appendint_1 _keyCode) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.get-field f_DEVICE_ID_LABEL (JR.get-field f_inputFactory this))) jm_appendint_1 _deviceId) jm_toString_0) this (JR.get-field f_KEY_RELEASED (JR.get-field f_gameInputStrings this)))
                (set! _gameKey (JR.get-field f_KEY_NUM0 (GameKeyFactory.jm_getInstance_0)))
                (set! _gameKeyEventSourceInterface _canvas)
                (set! _gameKeyEvent (JR.send (JR.get-field f_gameKeyEventFactory this) jm_getInstanceForInput_2 _gameKeyEventSourceInterface _gameKey))
                (JR.send (JR.get-field f_upGameKeyEventHandler this) jm_fireEvent_1 _gameKeyEvent)
                (JR.send (JR.send (JR.get-field f_upGameKeyEventHandler this) jm_getInstanceForDevice_1 _deviceId) jm_fireEvent_1 _gameKeyEvent)))))))))
(define (FormInputProcessor.jclassValue) FormInputProcessor%)
(JR.registerType "FormInputProcessor" FormInputProcessor%)

(JR.registerClass! FormInputProcessor% InputProcessor% #f)

(define (FormInputProcessor.jinit_1 this _allBinaryGameCanvas)
  (InputProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_gameKeyEventFactory this (GameKeyEventFactory.jm_getInstance_0))
    (set-field! f_downKeyEventHandler this (DownKeyEventHandler.jm_getInstance_0))
    (set-field! f_upGameKeyEventHandler this (UpGameKeyEventHandler.jm_getInstance_0))
    (set-field! f_inputFactory this (InputFactory.jm_getInstance_0))
    (set-field! f_platformKeyFactory this (PlatformKeyFactory.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allBinaryGameCanvas this _allBinaryGameCanvas))))
(define (FormInputProcessor.jnew_1 _allBinaryGameCanvas)
  (JR.clinitChain InputProcessor%)
  (define this (new FormInputProcessor% [jclass "FormInputProcessor"]))
  (FormInputProcessor.jinit_1 this _allBinaryGameCanvas)
  this)



