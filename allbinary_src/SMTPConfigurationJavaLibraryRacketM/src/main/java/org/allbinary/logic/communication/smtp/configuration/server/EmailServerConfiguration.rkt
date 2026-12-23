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
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "./EmailServerConfigurationInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./EmailServerConfigurationData.rkt" (EmailServerConfigurationData.jstatic_ACCOUNT EmailServerConfigurationData.jstatic_PASSWORD EmailServerConfigurationData.jstatic_SERVER)])
(provide (all-defined-out))
(provide (all-from-out "./EmailServerConfigurationInterface.rkt"))

(define EmailServerConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration")
    (field [f_logUtil JR.null])
    (field [f_accountName JR.null])
    (field [f_password JR.null])
    (field [f_smtpServer JR.null])
    (define/public (jm_setSmtpServer_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_smtpServer this _value))))
    (define/public (jm_getSmtpServer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_smtpServer this)))))
    (define/public (jm_getAccountName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_accountName this)))))
    (define/public (jm_setAccountName_1 _accountName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_accountName this _accountName))))
    (define/public (jm_getPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_password this)))))
    (define/public (jm_setPassword_1 _password)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_password this _password))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send this jm_toString_0) this "EmailServerConfiguration"))))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "Email Server Configuration:\n" "Smtp Server: \n") (JR.str (JR.send this jm_getSmtpServer_0))) "\nAccount Name: ") (JR.str (JR.send this jm_getAccountName_0))) "\nPassword: ") (JR.str (JR.send this jm_getPassword_0)))))))))
(define (EmailServerConfiguration.jclassValue) EmailServerConfiguration%)
(JR.registerType "EmailServerConfiguration" EmailServerConfiguration%)

(define (EmailServerConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings))))
        (JR.send this jm_setSmtpServer_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
(define (EmailServerConfiguration.jnew_0)
  (define this (new EmailServerConfiguration% [jclass "EmailServerConfiguration"]))
  (EmailServerConfiguration.jinit_0 this)
  this)

(define (EmailServerConfiguration.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this "EmailServerConfiguration(HashMap)")))
        (JR.send this jm_setAccountName_1 (JR.send _hashMap jm_get_1 (EmailServerConfigurationData.jstatic_ACCOUNT)))
        (JR.send this jm_setPassword_1 (JR.send _hashMap jm_get_1 (EmailServerConfigurationData.jstatic_PASSWORD)))
        (JR.send this jm_setSmtpServer_1 (JR.send _hashMap jm_get_1 (EmailServerConfigurationData.jstatic_SERVER)))
        (JR.send this jm_log_0))))
(define (EmailServerConfiguration.jnew_1 _hashMap)
  (define this (new EmailServerConfiguration% [jclass "EmailServerConfiguration"]))
  (EmailServerConfiguration.jinit_1 this _hashMap)
  this)

(define (EmailServerConfiguration.jinit_3 this _account _password _server)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this "EmailServerConfiguration(HashMap)")))
        (JR.send this jm_setAccountName_1 _account)
        (JR.send this jm_setPassword_1 _password)
        (JR.send this jm_setSmtpServer_1 _server)
        (JR.send this jm_log_0))))
(define (EmailServerConfiguration.jnew_3 _account _password _server)
  (define this (new EmailServerConfiguration% [jclass "EmailServerConfiguration"]))
  (EmailServerConfiguration.jinit_3 this _account _password _server)
  this)



