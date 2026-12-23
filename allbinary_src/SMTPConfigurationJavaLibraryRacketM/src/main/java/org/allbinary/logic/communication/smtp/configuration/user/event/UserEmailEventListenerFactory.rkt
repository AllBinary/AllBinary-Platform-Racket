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
;; package org.allbinary.logic.communication.smtp.configuration.user.event

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define UserEmailEventListenerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory")))
(define (UserEmailEventListenerFactory.jclassValue) UserEmailEventListenerFactory%)
(JR.registerType "UserEmailEventListenerFactory" UserEmailEventListenerFactory%)

(define (UserEmailEventListenerFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserEmailEventListenerFactory.jnew_0)
  (define this (new UserEmailEventListenerFactory% [jclass "UserEmailEventListenerFactory"]))
  (UserEmailEventListenerFactory.jinit_0 this)
  this)

(define (UserEmailEventListenerFactory.jm_getInstance_3 _abeClientInformation _userEmailEventConfigurationInterface _userInterface)
    (let ([_params JR.null][_classes JR.null])
      (let/ec jreturn
        (set! _params (JR.newArray JR.null 1))
        (set! _classes (JR.newArray JR.null 1))
        (vector-set! _classes 0 "org.allbinary.business.user.UserInterface")
        (vector-set! _params 0 _userInterface)
        (jreturn (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_4 _abeClientInformation (JR.send _userEmailEventConfigurationInterface jm_getEventListenerClassPath_0) _classes _params)))))



