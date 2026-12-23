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
;; package org.allbinary.logic.communication.smtp.event.handler

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/smtp/event/EmailEvent.rkt" (EmailEvent.jnew_4)])
(provide (all-defined-out))

(define UserEmailEventHandler%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler")
    (field [f_emailVector JR.null])
    (field [f_emailInfo JR.null])
    (field [f_userEmailEventNameData JR.null])
    (define/public (jm_receiveEmailInfo_2 _userEmailEventNameData _emailInfo)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailEventNameData this _userEmailEventNameData)
        (JR.set-field! f_emailInfo this _emailInfo)
        (JR.send this jm_fireEmailEvent_0))))
    (define/public (jm_addListener_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "BasicArrayList"))
         ((lambda (_vector)
    (let ([_size JR.null][_userEmailEventListenerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _userEmailEventListenerInterface (JR.send _vector jm_get_1 _index))
            (JR.send this jm_addListener_1 _userEmailEventListenerInterface))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))))) jp1)]
        [else
         ((lambda (_emailEventListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_emailVector this) jm_add_1 _emailEventListenerInterface)))) jp1)]))
    (define/public (jm_removeListener_1 _emailEventListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_emailVector this) jm_remove_1 _emailEventListenerInterface))))
    (define/public (jm_fireEmailEvent_0)
    (let ([_emailEvent JR.null][_size JR.null][_emailEventListenerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _emailEvent (EmailEvent.jnew_4 this (JR.get-field f_userEmailEventNameData this) (JR.get-field f_emailInfo this) 0))
        (set! _size (JR.send (JR.get-field f_emailVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _emailEventListenerInterface (JR.send (JR.get-field f_emailVector this) jm_get_1 _index))
            (JR.send _emailEventListenerInterface jm_onEmailSendRequest_1 _emailEvent))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (UserEmailEventHandler.jclassValue) UserEmailEventHandler%)
(JR.registerType "UserEmailEventHandler" UserEmailEventHandler%)

(define (UserEmailEventHandler.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_emailVector this (BasicArrayListD.jnew_0)))))
(define (UserEmailEventHandler.jnew_0)
  (define this (new UserEmailEventHandler% [jclass "UserEmailEventHandler"]))
  (UserEmailEventHandler.jinit_0 this)
  this)



