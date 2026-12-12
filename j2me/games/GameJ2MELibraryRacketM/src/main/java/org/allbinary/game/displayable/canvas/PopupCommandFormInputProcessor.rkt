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
(provide (all-defined-out))
(provide (all-from-out "./CommandFormInputProcessor.rkt"))

(define PopupCommandFormInputProcessor%
  (class CommandFormInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.PopupCommandFormInputProcessor")
    (define/override (jm_processInput_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_processInput_1 _key)))))
    (define/override (jm_processMotionInput_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn
        (super jm_processMotionInput_1 _motionGestureEvent))))))
(define (PopupCommandFormInputProcessor.jclassValue) PopupCommandFormInputProcessor%)
(JR.registerType "PopupCommandFormInputProcessor" PopupCommandFormInputProcessor%)

(JR.registerClass! PopupCommandFormInputProcessor% CommandFormInputProcessor% #f)

(define (PopupCommandFormInputProcessor.jinit_5 this _gameKeyEventList _playerInputId _gameCanvas _form _popupMenuInputProcessor)
  (CommandFormInputProcessor.jinit_4 this _gameKeyEventList _playerInputId _gameCanvas _form)
    (let ()
      (let/ec jreturn
        (void))))
(define (PopupCommandFormInputProcessor.jnew_5 _gameKeyEventList _playerInputId _gameCanvas _form _popupMenuInputProcessor)
  (JR.clinitChain CommandFormInputProcessor%)
  (define this (new PopupCommandFormInputProcessor% [jclass "PopupCommandFormInputProcessor"]))
  (PopupCommandFormInputProcessor.jinit_5 this _gameKeyEventList _playerInputId _gameCanvas _form _popupMenuInputProcessor)
  this)



