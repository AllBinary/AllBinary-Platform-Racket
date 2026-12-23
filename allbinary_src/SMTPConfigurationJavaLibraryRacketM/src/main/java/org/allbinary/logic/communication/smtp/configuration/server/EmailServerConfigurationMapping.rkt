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
  "../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./EmailServerConfigurationData.rkt" (EmailServerConfigurationData.jstatic_SERVER EmailServerConfigurationData.jstatic_ACCOUNT EmailServerConfigurationData.jstatic_PASSWORD EmailServerConfigurationData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define EmailServerConfigurationMapping%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping")
    (field [f_emailServerConfigurationInterface JR.null])
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (EmailServerConfigurationData.jstatic_SERVER) (JR.send (JR.get-field f_emailServerConfigurationInterface this) jm_getSmtpServer_0))
        (JR.send _hashMap jm_put_2 (EmailServerConfigurationData.jstatic_ACCOUNT) (JR.send (JR.get-field f_emailServerConfigurationInterface this) jm_getAccountName_0))
        (JR.send _hashMap jm_put_2 (EmailServerConfigurationData.jstatic_PASSWORD) (JR.send (JR.get-field f_emailServerConfigurationInterface this) jm_getPassword_0))
        (jreturn _hashMap))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (EmailServerConfigurationData.jstatic_NAME)))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.send (JR.get-field f_emailServerConfigurationInterface this) jm_getSmtpServer_0))
        (jreturn _vector))))))
(define (EmailServerConfigurationMapping.jclassValue) EmailServerConfigurationMapping%)
(JR.registerType "EmailServerConfigurationMapping" EmailServerConfigurationMapping%)

(define (EmailServerConfigurationMapping.jinit_1 this _emailServerConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_emailServerConfigurationInterface this _emailServerConfigurationInterface))))
(define (EmailServerConfigurationMapping.jnew_1 _emailServerConfigurationInterface)
  (define this (new EmailServerConfigurationMapping% [jclass "EmailServerConfigurationMapping"]))
  (EmailServerConfigurationMapping.jinit_1 this _emailServerConfigurationInterface)
  this)



