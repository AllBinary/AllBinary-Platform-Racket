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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/event/DownGameKeyEventHandler.rkt" (DownGameKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/event/UpGameKeyEventHandler.rkt" (UpGameKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["./BasicTouchInputFactory.rkt" (BasicTouchInputFactory.jm_getInstance_0)])
(lazy-require ["./CurrentlyPressedTouchButtonSingleton.rkt" (CurrentlyPressedTouchButtonSingleton.jm_getInstance_0)])
(lazy-require ["./ReleaseHelper.rkt" (ReleaseHelper.jnew_1)])
(lazy-require ["./TouchScreenFactory.rkt" (TouchScreenFactory.jm_getInstance_0)])
(lazy-require ["./MultitouchReleaseHelper.rkt" (MultitouchReleaseHelper.jnew_1)])
(lazy-require ["./TouchButtonFactory.rkt" (TouchButtonFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define TouchButtonRecognizer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonRecognizer")
    (field [f_logUtil JR.null])
    (field [f_rectangleCollisionUtil JR.null])
    (field [f_upGameKeyEventHandler JR.null])
    (field [f_downGameKeyEventHandler JR.null])
    (field [f_lastPressedTouchButtonInput JR.null])
    (field [f_currentlyPressedTouchButtonSingleton JR.null])
    (field [f_releaseHelper JR.null])
    (define/public (jm_processRelease_2 _touchButtonInput _deviceId)
    (let ([_gameKeyEvent JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_releaseHelper this) jm_release_2 _touchButtonInput _deviceId)
        (set! _gameKeyEvent (JR.send _touchButtonInput jm_getGameKeyEvent_0))
        (JR.send (JR.get-field f_upGameKeyEventHandler this) jm_fireEvent_1 _gameKeyEvent)
        (JR.send (JR.send (JR.get-field f_upGameKeyEventHandler this) jm_getInstanceForDevice_1 _deviceId) jm_fireEvent_1 _gameKeyEvent)
        (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton this) jm_remove_1 _touchButtonInput))))
    (define/public (jm_releaseTouchButtonInput_3 _x _y _deviceId)
    (let ([_touchButtonInput JR.null][_list JR.null][_rectangle JR.null][_point JR.null][_touchButton JR.null][_index JR.null])
      (let/ec jreturn
        (set! _touchButtonInput (JR.get-field f_lastPressedTouchButtonInput this))
        (if (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton this) jm_contains_1 _touchButtonInput)
            (begin
            (JR.set-field! f_lastPressedTouchButtonInput this (JR.get-field f_NONE (BasicTouchInputFactory.jm_getInstance_0)))
            (JR.send this jm_processRelease_2 _touchButtonInput _deviceId)
            (jreturn #t))
            (begin
            (set! _list (JR.send (TouchButtonFactory.jm_getInstance_0) jm_getList_0))
            (set! _rectangle JR.null)
            (set! _point JR.null)
            (set! _touchButton JR.null)
            (begin
                (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _touchButton (vector-ref (JR.get-field f_objectArray _list) _index))
                (set! _rectangle (JR.send _touchButton jm_getRectangle_0))
                (set! _point (JR.send _rectangle jm_getPoint_0))
                (when (JR.send (JR.get-field f_rectangleCollisionUtil this) jm_isInside_6 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0) (JR.send _rectangle jm_getMaxX_0) (JR.send _rectangle jm_getMaxY_0) _x _y)
                    (begin
                    (set! _touchButtonInput (JR.send _touchButton jm_getTouchButtonInput_0))
                    (JR.send this jm_processRelease_2 _touchButtonInput _deviceId)
                    (jreturn #t))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))))
        (jreturn #f))))
    (define/public (jm_pressTouchButtonInput_3 _x _y _deviceId)
    (let ([_list JR.null][_rectangle JR.null][_point JR.null][_touchButton JR.null][_touchButtonInput JR.null][_gameKeyEvent JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (JR.send (TouchButtonFactory.jm_getInstance_0) jm_getList_0))
        (set! _rectangle JR.null)
        (set! _point JR.null)
        (set! _touchButton JR.null)
        (set! _touchButtonInput JR.null)
        (set! _gameKeyEvent JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _touchButton (vector-ref (JR.get-field f_objectArray _list) _index))
            (set! _rectangle (JR.send _touchButton jm_getRectangle_0))
            (set! _point (JR.send _rectangle jm_getPoint_0))
            (when (JR.send (JR.get-field f_rectangleCollisionUtil this) jm_isInside_6 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0) (JR.send _rectangle jm_getMaxX_0) (JR.send _rectangle jm_getMaxY_0) _x _y)
                (begin
                (set! _touchButtonInput (JR.send _touchButton jm_getTouchButtonInput_0))
                (when (not (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton this) jm_contains_1 _touchButtonInput))
                    (begin
                    (JR.send (JR.get-field f_releaseHelper this) jm_release_2 _touchButtonInput _deviceId)
                    (JR.set-field! f_lastPressedTouchButtonInput this _touchButtonInput)
                    (JR.send (JR.get-field f_currentlyPressedTouchButtonSingleton this) jm_add_1 _touchButtonInput)
                    (set! _gameKeyEvent (JR.send _touchButtonInput jm_getGameKeyEvent_0))
                    (JR.send (JR.get-field f_downGameKeyEventHandler this) jm_fireEvent_1 _gameKeyEvent)
                    (JR.send (JR.send (JR.get-field f_downGameKeyEventHandler this) jm_getInstanceForDevice_1 _deviceId) jm_fireEvent_1 _gameKeyEvent)))
                (jreturn #t))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn #f))))))
(define (TouchButtonRecognizer.jclassValue) TouchButtonRecognizer%)
(JR.registerType "TouchButtonRecognizer" TouchButtonRecognizer%)

(define (TouchButtonRecognizer.jinit_0 this)
    (JR.set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (JR.set-field! f_rectangleCollisionUtil this (RectangleCollisionUtil.jm_getInstance_0))
    (JR.set-field! f_upGameKeyEventHandler this (UpGameKeyEventHandler.jm_getInstance_0))
    (JR.set-field! f_downGameKeyEventHandler this (DownGameKeyEventHandler.jm_getInstance_0))
    (JR.set-field! f_lastPressedTouchButtonInput this (JR.get-field f_NONE (BasicTouchInputFactory.jm_getInstance_0)))
    (JR.set-field! f_currentlyPressedTouchButtonSingleton this (CurrentlyPressedTouchButtonSingleton.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (if (JR.send (TouchScreenFactory.jm_getInstance_0) jm_isMultiTouch_0)
            (begin
            (JR.set-field! f_releaseHelper this (MultitouchReleaseHelper.jnew_1 this)))
            (begin
            (JR.set-field! f_releaseHelper this (ReleaseHelper.jnew_1 this)))))))
(define (TouchButtonRecognizer.jnew_0)
  (define this (new TouchButtonRecognizer% [jclass "TouchButtonRecognizer"]))
  (TouchButtonRecognizer.jinit_0 this)
  this)



