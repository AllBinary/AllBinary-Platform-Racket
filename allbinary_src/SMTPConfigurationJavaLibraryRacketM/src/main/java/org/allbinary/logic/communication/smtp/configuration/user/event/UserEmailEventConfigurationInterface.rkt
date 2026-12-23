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
(provide (all-defined-out))

(define UserEmailEventConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_setName_1 _name)
      (raise (JR.newException "AbstractMethodError" "setName")))
    (define/public (jm_getEventListenerClassPath_0)
      (raise (JR.newException "AbstractMethodError" "getEventListenerClassPath")))
    (define/public (jm_setEventListenerClassPath_1 _eventListenerClassPath)
      (raise (JR.newException "AbstractMethodError" "setEventListenerClassPath")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (UserEmailEventConfigurationInterface.jclassValue) UserEmailEventConfigurationInterface%)
(JR.registerType "UserEmailEventConfigurationInterface" UserEmailEventConfigurationInterface%)

(define (UserEmailEventConfigurationInterface.jinit_0 this)
  (void))
(define (UserEmailEventConfigurationInterface.jnew_0)
  (define this (new UserEmailEventConfigurationInterface% [jclass "UserEmailEventConfigurationInterface"]))
  (UserEmailEventConfigurationInterface.jinit_0 this)
  this)



