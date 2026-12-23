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
;; package org.allbinary.business.context.configuration

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "./ContextConfigurationInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfiguration.rkt" (EmailServerConfiguration.jnew_0 EmailServerConfiguration.jnew_1)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ContextConfigurationInterface.rkt"))

(define ContextConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.configuration.ContextConfiguration")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_emailServerConfigurationInterface JR.null])
    (define/public (jm_getEmailServerConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_emailServerConfigurationInterface this)))))
    (define/public (jm_setEmailServerConfigurationInterface_1 _emailServerConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_emailServerConfigurationInterface this _emailServerConfigurationInterface))))))
(define (ContextConfiguration.jclassValue) ContextConfiguration%)
(JR.registerType "ContextConfiguration" ContextConfiguration%)

(define (ContextConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "ContextConfiguration")
        (JR.send this jm_setEmailServerConfigurationInterface_1 (EmailServerConfiguration.jnew_0)))))
(define (ContextConfiguration.jnew_0)
  (define this (new ContextConfiguration% [jclass "ContextConfiguration"]))
  (ContextConfiguration.jinit_0 this)
  this)

(define (ContextConfiguration.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "ContextConfiguration(HashMap)")
        (JR.send this jm_setEmailServerConfigurationInterface_1 (EmailServerConfiguration.jnew_1 _hashMap)))))
(define (ContextConfiguration.jnew_1 _hashMap)
  (define this (new ContextConfiguration% [jclass "ContextConfiguration"]))
  (ContextConfiguration.jinit_1 this _hashMap)
  this)



