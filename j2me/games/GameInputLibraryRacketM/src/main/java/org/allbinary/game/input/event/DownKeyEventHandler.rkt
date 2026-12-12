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
;; package org.allbinary.game.input.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DownKeyEventHandlerBase.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/LocalPlayerInputIdFactory.rkt" (LocalPlayerInputIdFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./DownKeyEventHandlerBase.rkt"))

(define DownKeyEventHandler%
  (class DownKeyEventHandlerBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.event.DownKeyEventHandler")
    (field [f_playerInputIdFactory JR.null])
    (define/public (jm_getInstanceForDevice_1 _deviceId)
    (let ([_playerInputId JR.null])
      (let/ec jreturn
        (set! _playerInputId (JR.send (JR.get-field f_playerInputIdFactory this) jm_getPlayerForDevice_1 _deviceId))
        (jreturn (vector-ref (DownKeyEventHandler.jstatic_instanceArray) _playerInputId)))))
    (define/public (jm_getInstanceForPlayer_1 _playerInputId)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (DownKeyEventHandler.jstatic_instanceArray) _playerInputId)))))
    (define/override (jm_removeAllListeners_0)
    (let ([_index JR.null])
      (let/ec jreturn
        (super jm_removeAllListeners_0)
        (begin
            (set! _index (JR.i32 (- (JR.length (DownKeyEventHandler.jstatic_instanceArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (DownKeyEventHandler.jstatic_instanceArray) _index) jm_removeAllListeners_0))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_removeListenerSingleThreaded_1 _eventListenerInterface)
    (let ([_index JR.null])
      (let/ec jreturn
        (super jm_removeListenerSingleThreaded_1 _eventListenerInterface)
        (begin
            (set! _index (JR.i32 (- (JR.length (DownKeyEventHandler.jstatic_instanceArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (DownKeyEventHandler.jstatic_instanceArray) _index) jm_removeListenerSingleThreaded_1 _eventListenerInterface))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_removeListener_1 _eventListenerInterface)
    (let ([_index JR.null])
      (let/ec jreturn
        (super jm_removeListener_1 _eventListenerInterface)
        (begin
            (set! _index (JR.i32 (- (JR.length (DownKeyEventHandler.jstatic_instanceArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (DownKeyEventHandler.jstatic_instanceArray) _index) jm_removeListener_1 _eventListenerInterface))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
(define (DownKeyEventHandler.jclassValue) DownKeyEventHandler%)
(JR.registerType "DownKeyEventHandler" DownKeyEventHandler%)

(JR.registerClass! DownKeyEventHandler% DownKeyEventHandlerBase% #f)

(define DownKeyEventHandler.jcell_instance 'jnone)
(define (DownKeyEventHandler.jstatic_instance)
  (JR.clinitChain DownKeyEventHandlerBase%)
  (when (eq? DownKeyEventHandler.jcell_instance 'jnone) (set! DownKeyEventHandler.jcell_instance (DownKeyEventHandler.jnew_0)))
  DownKeyEventHandler.jcell_instance)
(define (DownKeyEventHandler.jsetstatic_instance value)
  (JR.clinitChain DownKeyEventHandlerBase%) (set! DownKeyEventHandler.jcell_instance value))

(define DownKeyEventHandler.jcell_instanceArray 'jnone)
(define (DownKeyEventHandler.jstatic_instanceArray)
  (JR.clinitChain DownKeyEventHandlerBase%)
  (when (eq? DownKeyEventHandler.jcell_instanceArray 'jnone) (set! DownKeyEventHandler.jcell_instanceArray (vector (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0))))
  DownKeyEventHandler.jcell_instanceArray)
(define (DownKeyEventHandler.jsetstatic_instanceArray value)
  (JR.clinitChain DownKeyEventHandlerBase%) (set! DownKeyEventHandler.jcell_instanceArray value))

(define (DownKeyEventHandler.jinit_0 this)
  (DownKeyEventHandlerBase.jinit_0 this)
    (JR.set-field! f_playerInputIdFactory this (LocalPlayerInputIdFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (DownKeyEventHandler.jnew_0)
  (JR.clinitChain DownKeyEventHandlerBase%)
  (define this (new DownKeyEventHandler% [jclass "DownKeyEventHandler"]))
  (DownKeyEventHandler.jinit_0 this)
  this)

(define (DownKeyEventHandler.jm_getInstance_0)
  (JR.clinitChain DownKeyEventHandlerBase%)
    (let ()
      (let/ec jreturn
        (jreturn (DownKeyEventHandler.jstatic_instance)))))



