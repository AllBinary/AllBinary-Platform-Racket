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
;; package org.allbinary.logic.communication.smtp.configuration.server

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define EmailServerConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface")
    (define/public (jm_setSmtpServer_1 _value)
      (raise (JR.newException "AbstractMethodError" "setSmtpServer")))
    (define/public (jm_getSmtpServer_0)
      (raise (JR.newException "AbstractMethodError" "getSmtpServer")))
    (define/public (jm_getAccountName_0)
      (raise (JR.newException "AbstractMethodError" "getAccountName")))
    (define/public (jm_setAccountName_1 _accountName)
      (raise (JR.newException "AbstractMethodError" "setAccountName")))
    (define/public (jm_getPassword_0)
      (raise (JR.newException "AbstractMethodError" "getPassword")))
    (define/public (jm_setPassword_1 _password)
      (raise (JR.newException "AbstractMethodError" "setPassword")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))
    (define/override (jm_toString_0)
      (raise (JR.newException "AbstractMethodError" "toString")))))
(define (EmailServerConfigurationInterface.jclassValue) EmailServerConfigurationInterface%)
(JR.registerType "EmailServerConfigurationInterface" EmailServerConfigurationInterface%)

(define (EmailServerConfigurationInterface.jinit_0 this)
  (void))
(define (EmailServerConfigurationInterface.jnew_0)
  (define this (new EmailServerConfigurationInterface% [jclass "EmailServerConfigurationInterface"]))
  (EmailServerConfigurationInterface.jinit_0 this)
  this)



