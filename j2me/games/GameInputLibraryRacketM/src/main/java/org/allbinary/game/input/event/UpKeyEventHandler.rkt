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
  "./UpKeyEventHandlerBase.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/LocalPlayerInputIdFactory.rkt" (LocalPlayerInputIdFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./UpKeyEventHandlerBase.rkt"))

(define UpKeyEventHandler%
  (class UpKeyEventHandlerBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.event.UpKeyEventHandler")
    (field [f_playerInputIdFactory JR.null])
    (define/public (jm_getInstanceForDevice_1 _deviceId)
    (let ([_playerInputId JR.null])
      (let/ec jreturn
        (set! _playerInputId (JR.send (JR.get-field f_playerInputIdFactory this) jm_getPlayerForDevice_1 _deviceId))
        (jreturn (vector-ref (UpKeyEventHandler.jstatic_instanceArray) _playerInputId)))))
    (define/public (jm_getInstanceForPlayer_1 _playerInputId)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (UpKeyEventHandler.jstatic_instanceArray) _playerInputId)))))
    (define/override (jm_removeAllListeners_0)
    (let ([_index JR.null])
      (let/ec jreturn
        (super jm_removeAllListeners_0)
        (begin
            (set! _index (JR.i32 (- (JR.length (UpKeyEventHandler.jstatic_instanceArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (UpKeyEventHandler.jstatic_instanceArray) _index) jm_removeAllListeners_0))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_removeListenerSingleThreaded_1 _eventListenerInterface)
    (let ([_index JR.null])
      (let/ec jreturn
        (super jm_removeListenerSingleThreaded_1 _eventListenerInterface)
        (begin
            (set! _index (JR.i32 (- (JR.length (UpKeyEventHandler.jstatic_instanceArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (UpKeyEventHandler.jstatic_instanceArray) _index) jm_removeListenerSingleThreaded_1 _eventListenerInterface))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_removeListener_1 _eventListenerInterface)
    (let ([_index JR.null])
      (let/ec jreturn
        (super jm_removeListener_1 _eventListenerInterface)
        (begin
            (set! _index (JR.i32 (- (JR.length (UpKeyEventHandler.jstatic_instanceArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (UpKeyEventHandler.jstatic_instanceArray) _index) jm_removeListener_1 _eventListenerInterface))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
(define (UpKeyEventHandler.jclassValue) UpKeyEventHandler%)
(JR.registerType "UpKeyEventHandler" UpKeyEventHandler%)

(JR.registerClass! UpKeyEventHandler% UpKeyEventHandlerBase% #f)

(define UpKeyEventHandler.jcell_instance 'jnone)
(define (UpKeyEventHandler.jstatic_instance)
  (JR.clinitChain UpKeyEventHandlerBase%)
  (when (eq? UpKeyEventHandler.jcell_instance 'jnone) (set! UpKeyEventHandler.jcell_instance (UpKeyEventHandler.jnew_0)))
  UpKeyEventHandler.jcell_instance)
(define (UpKeyEventHandler.jsetstatic_instance value)
  (JR.clinitChain UpKeyEventHandlerBase%) (set! UpKeyEventHandler.jcell_instance value))

(define UpKeyEventHandler.jcell_instanceArray 'jnone)
(define (UpKeyEventHandler.jstatic_instanceArray)
  (JR.clinitChain UpKeyEventHandlerBase%)
  (when (eq? UpKeyEventHandler.jcell_instanceArray 'jnone) (set! UpKeyEventHandler.jcell_instanceArray (vector (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0))))
  UpKeyEventHandler.jcell_instanceArray)
(define (UpKeyEventHandler.jsetstatic_instanceArray value)
  (JR.clinitChain UpKeyEventHandlerBase%) (set! UpKeyEventHandler.jcell_instanceArray value))

(define (UpKeyEventHandler.jinit_0 this)
  (UpKeyEventHandlerBase.jinit_0 this)
    (JR.set-field! f_playerInputIdFactory this (LocalPlayerInputIdFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (UpKeyEventHandler.jnew_0)
  (JR.clinitChain UpKeyEventHandlerBase%)
  (define this (new UpKeyEventHandler% [jclass "UpKeyEventHandler"]))
  (UpKeyEventHandler.jinit_0 this)
  this)

(define (UpKeyEventHandler.jm_getInstance_0)
  (JR.clinitChain UpKeyEventHandlerBase%)
    (let ()
      (let/ec jreturn
        (jreturn (UpKeyEventHandler.jstatic_instance)))))



