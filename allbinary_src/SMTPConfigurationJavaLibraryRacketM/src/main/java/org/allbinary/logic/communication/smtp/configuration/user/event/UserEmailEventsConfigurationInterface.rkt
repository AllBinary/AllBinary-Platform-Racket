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
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt")
(provide (all-defined-out))

(define UserEmailEventsConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface")
    (define/public (jm_getEventConfigurationHashMap_0)
      (raise (JR.newException "AbstractMethodError" "getEventConfigurationHashMap")))
    (define/public (jm_addUserEmailEventConfiguration_1 _userEmailEventConfigurationInterface)
      (raise (JR.newException "AbstractMethodError" "addUserEmailEventConfiguration")))
    (define/public (jm_getEventListener_3 _abeClientInformation _userEmailEventNameData _userInterface)
      (raise (JR.newException "AbstractMethodError" "getEventListener")))))
(define (UserEmailEventsConfigurationInterface.jclassValue) UserEmailEventsConfigurationInterface%)
(JR.registerType "UserEmailEventsConfigurationInterface" UserEmailEventsConfigurationInterface%)

(define (UserEmailEventsConfigurationInterface.jinit_0 this)
  (void))
(define (UserEmailEventsConfigurationInterface.jnew_0)
  (define this (new UserEmailEventsConfigurationInterface% [jclass "UserEmailEventsConfigurationInterface"]))
  (UserEmailEventsConfigurationInterface.jinit_0 this)
  this)



