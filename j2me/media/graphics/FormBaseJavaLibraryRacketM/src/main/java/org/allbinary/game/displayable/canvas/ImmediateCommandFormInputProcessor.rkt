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
  "./CommandFormInputProcessor.rkt")
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./CommandFormInputProcessor.rkt"))

(define ImmediateCommandFormInputProcessor%
  (class CommandFormInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor")
    (field [f_timeHelper JR.null])
    (field [f_gameCommandCanvas JR.null])
    (define/override (jm_onPressGameKeyEvent_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ON_PRESS_GAME_KEY (JR.get-field f_gameInputStrings this)) _e)))])
            (super jm_onPressGameKeyEvent_1 _gameKeyEvent)
            (when (JR.send (JR.get-field f_timeHelper this) jm_isTimeTNT_0)
                (begin
                (JR.send this jm_processInputList_0)
                (JR.send (JR.get-field f_repaintBehavior (JR.get-field f_gameCommandCanvas this)) jm_onChangeRepaint_1 (JR.send this jm_getCanvas_0))))))))
    (define/override (jm_onDownGameKeyEvent_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ON_DOWN_GAME_KEY (JR.get-field f_gameInputStrings this)) _e)))])
            (super jm_onDownGameKeyEvent_1 _gameKeyEvent)
            (when (JR.send (JR.get-field f_timeHelper this) jm_isTimeTNT_0)
                (begin
                (JR.send this jm_processInputList_0)
                (JR.send (JR.get-field f_repaintBehavior (JR.get-field f_gameCommandCanvas this)) jm_onChangeRepaint_1 (JR.send this jm_getCanvas_0))))))))
    (define/override (jm_onUpGameKeyEvent_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ON_UP_GAME_KEY (JR.get-field f_gameInputStrings this)) _e)))])
            (super jm_onUpGameKeyEvent_1 _gameKeyEvent)
            (when (JR.send (JR.get-field f_timeHelper this) jm_isTimeTNT_0)
                (begin
                (JR.send this jm_processInputList_0)
                (JR.send (JR.get-field f_repaintBehavior (JR.get-field f_gameCommandCanvas this)) jm_onChangeRepaint_1 (JR.send this jm_getCanvas_0))))))))
    (define/override (jm_onMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onMotionGestureEvent" _e)))])
            (super jm_onMotionGestureEvent_1 _motionGestureEvent)
            (when (JR.send (JR.get-field f_timeHelper this) jm_isTimeTNT_0)
                (begin
                (JR.send this jm_processInputList_0)
                (JR.send (JR.get-field f_repaintBehavior (JR.get-field f_gameCommandCanvas this)) jm_onChangeRepaint_1 (JR.send this jm_getCanvas_0))))))))))
(define (ImmediateCommandFormInputProcessor.jclassValue) ImmediateCommandFormInputProcessor%)
(JR.registerType "ImmediateCommandFormInputProcessor" ImmediateCommandFormInputProcessor%)

(JR.registerClass! ImmediateCommandFormInputProcessor% CommandFormInputProcessor% #f)

(define (ImmediateCommandFormInputProcessor.jinit_4 this _gameKeyEventList _playerInputId _gameCommandCanvas _form)
  (CommandFormInputProcessor.jinit_4 this _gameKeyEventList _playerInputId _gameCommandCanvas _form)
    (set-field! f_timeHelper this (TimeDelayHelper.jnew_1 25))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_gameCommandCanvas this _gameCommandCanvas))))
(define (ImmediateCommandFormInputProcessor.jnew_4 _gameKeyEventList _playerInputId _gameCommandCanvas _form)
  (JR.clinitChain CommandFormInputProcessor%)
  (define this (new ImmediateCommandFormInputProcessor% [jclass "ImmediateCommandFormInputProcessor"]))
  (ImmediateCommandFormInputProcessor.jinit_4 this _gameKeyEventList _playerInputId _gameCommandCanvas _form)
  this)



