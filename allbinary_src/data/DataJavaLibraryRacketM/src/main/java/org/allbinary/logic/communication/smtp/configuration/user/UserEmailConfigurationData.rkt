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

(define UserEmailConfigurationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData")))
(define (UserEmailConfigurationData.jclassValue) UserEmailConfigurationData%)
(JR.registerType "UserEmailConfigurationData" UserEmailConfigurationData%)

(define UserEmailConfigurationData.jcell_NAME 'jnone)
(define (UserEmailConfigurationData.jstatic_NAME)
  (when (eq? UserEmailConfigurationData.jcell_NAME 'jnone) (set! UserEmailConfigurationData.jcell_NAME "USER_EMAIL_CONFIGURATION_NAME"))
  UserEmailConfigurationData.jcell_NAME)
(define (UserEmailConfigurationData.jsetstatic_NAME value) (set! UserEmailConfigurationData.jcell_NAME value))

(define (UserEmailConfigurationData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserEmailConfigurationData.jnew_0)
  (define this (new UserEmailConfigurationData% [jclass "UserEmailConfigurationData"]))
  (UserEmailConfigurationData.jinit_0 this)
  this)



