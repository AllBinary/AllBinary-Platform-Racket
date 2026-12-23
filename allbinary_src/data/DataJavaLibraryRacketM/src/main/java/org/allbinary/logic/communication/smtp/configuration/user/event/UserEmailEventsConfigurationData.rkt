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

(define UserEmailEventsConfigurationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData")))
(define (UserEmailEventsConfigurationData.jclassValue) UserEmailEventsConfigurationData%)
(JR.registerType "UserEmailEventsConfigurationData" UserEmailEventsConfigurationData%)

(define UserEmailEventsConfigurationData.jcell_NAME 'jnone)
(define (UserEmailEventsConfigurationData.jstatic_NAME)
  (when (eq? UserEmailEventsConfigurationData.jcell_NAME 'jnone) (set! UserEmailEventsConfigurationData.jcell_NAME "EMAIL_EVENTS_CONFIGURATION_NAME"))
  UserEmailEventsConfigurationData.jcell_NAME)
(define (UserEmailEventsConfigurationData.jsetstatic_NAME value) (set! UserEmailEventsConfigurationData.jcell_NAME value))

(define (UserEmailEventsConfigurationData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserEmailEventsConfigurationData.jnew_0)
  (define this (new UserEmailEventsConfigurationData% [jclass "UserEmailEventsConfigurationData"]))
  (UserEmailEventsConfigurationData.jinit_0 this)
  this)



