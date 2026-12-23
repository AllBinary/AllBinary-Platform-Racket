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

(define EmailServerConfigurationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData")))
(define (EmailServerConfigurationData.jclassValue) EmailServerConfigurationData%)
(JR.registerType "EmailServerConfigurationData" EmailServerConfigurationData%)

(define EmailServerConfigurationData.jcell_NAME 'jnone)
(define (EmailServerConfigurationData.jstatic_NAME)
  (when (eq? EmailServerConfigurationData.jcell_NAME 'jnone) (set! EmailServerConfigurationData.jcell_NAME "EMAIL_SERVER_CONFIGURATION_NAME"))
  EmailServerConfigurationData.jcell_NAME)
(define (EmailServerConfigurationData.jsetstatic_NAME value) (set! EmailServerConfigurationData.jcell_NAME value))

(define EmailServerConfigurationData.jcell_SERVER 'jnone)
(define (EmailServerConfigurationData.jstatic_SERVER)
  (when (eq? EmailServerConfigurationData.jcell_SERVER 'jnone) (set! EmailServerConfigurationData.jcell_SERVER "EMAIL_SERVER_CONFIGURATION_SERVER"))
  EmailServerConfigurationData.jcell_SERVER)
(define (EmailServerConfigurationData.jsetstatic_SERVER value) (set! EmailServerConfigurationData.jcell_SERVER value))

(define EmailServerConfigurationData.jcell_ACCOUNT 'jnone)
(define (EmailServerConfigurationData.jstatic_ACCOUNT)
  (when (eq? EmailServerConfigurationData.jcell_ACCOUNT 'jnone) (set! EmailServerConfigurationData.jcell_ACCOUNT "EMAIL_SERVER_CONFIGURATION_ACCOUNT"))
  EmailServerConfigurationData.jcell_ACCOUNT)
(define (EmailServerConfigurationData.jsetstatic_ACCOUNT value) (set! EmailServerConfigurationData.jcell_ACCOUNT value))

(define EmailServerConfigurationData.jcell_PASSWORD 'jnone)
(define (EmailServerConfigurationData.jstatic_PASSWORD)
  (when (eq? EmailServerConfigurationData.jcell_PASSWORD 'jnone) (set! EmailServerConfigurationData.jcell_PASSWORD "EMAIL_SERVER_CONFIGURATION_PASSWORD"))
  EmailServerConfigurationData.jcell_PASSWORD)
(define (EmailServerConfigurationData.jsetstatic_PASSWORD value) (set! EmailServerConfigurationData.jcell_PASSWORD value))

(define (EmailServerConfigurationData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EmailServerConfigurationData.jnew_0)
  (define this (new EmailServerConfigurationData% [jclass "EmailServerConfigurationData"]))
  (EmailServerConfigurationData.jinit_0 this)
  this)



