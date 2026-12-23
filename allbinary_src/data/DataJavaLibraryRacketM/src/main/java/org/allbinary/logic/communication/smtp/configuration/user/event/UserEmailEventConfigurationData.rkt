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

(define UserEmailEventConfigurationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData")))
(define (UserEmailEventConfigurationData.jclassValue) UserEmailEventConfigurationData%)
(JR.registerType "UserEmailEventConfigurationData" UserEmailEventConfigurationData%)

(define UserEmailEventConfigurationData.jcell_NAME 'jnone)
(define (UserEmailEventConfigurationData.jstatic_NAME)
  (when (eq? UserEmailEventConfigurationData.jcell_NAME 'jnone) (set! UserEmailEventConfigurationData.jcell_NAME "EMAIL_EVENT_CONFIGURATION_NAME"))
  UserEmailEventConfigurationData.jcell_NAME)
(define (UserEmailEventConfigurationData.jsetstatic_NAME value) (set! UserEmailEventConfigurationData.jcell_NAME value))

(define UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH 'jnone)
(define (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH)
  (when (eq? UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH 'jnone) (set! UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"))
  UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH)
(define (UserEmailEventConfigurationData.jsetstatic_LISTENER_CLASSPATH value) (set! UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH value))

(define (UserEmailEventConfigurationData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserEmailEventConfigurationData.jnew_0)
  (define this (new UserEmailEventConfigurationData% [jclass "UserEmailEventConfigurationData"]))
  (UserEmailEventConfigurationData.jinit_0 this)
  this)



