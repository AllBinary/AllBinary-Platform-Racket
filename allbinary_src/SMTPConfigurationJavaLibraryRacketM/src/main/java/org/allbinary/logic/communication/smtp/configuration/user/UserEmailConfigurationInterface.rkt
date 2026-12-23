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
;; package org.allbinary.logic.communication.smtp.configuration.user

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define UserEmailConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface")
    (define/public (jm_getUserEmailEventsConfigurationInterface_0)
      (raise (JR.newException "AbstractMethodError" "getUserEmailEventsConfigurationInterface")))
    (define/public (jm_setUserEmailEventsConfigurationInterface_1 _emailEventsConfigurationInterface)
      (raise (JR.newException "AbstractMethodError" "setUserEmailEventsConfigurationInterface")))))
(define (UserEmailConfigurationInterface.jclassValue) UserEmailConfigurationInterface%)
(JR.registerType "UserEmailConfigurationInterface" UserEmailConfigurationInterface%)

(define (UserEmailConfigurationInterface.jinit_0 this)
  (void))
(define (UserEmailConfigurationInterface.jnew_0)
  (define this (new UserEmailConfigurationInterface% [jclass "UserEmailConfigurationInterface"]))
  (UserEmailConfigurationInterface.jinit_0 this)
  this)



