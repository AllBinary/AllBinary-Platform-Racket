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
;; package org.allbinary.business.user.modules.admin.configuration

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "./AdminConfigurationInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/context/configuration/ContextConfiguration.rkt" (ContextConfiguration.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/configuration/ContextConfigurationData.rkt" (ContextConfigurationData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/context/configuration/ContextConfigurationDomDocumentMapping.rkt" (ContextConfigurationDomDocumentMapping.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/configuration/ContextConfigurationInterfaceFactory.rkt" (ContextConfigurationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/context/configuration/ContextConfigurationPathUtil.rkt" (ContextConfigurationPathUtil.jm_getAbPath_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/control/crypt/file/CryptFileWriter.rkt" (CryptFileWriter.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./AdminConfigurationData.rkt" (AdminConfigurationData.jstatic_CONTEXTNAME)])
(provide (all-defined-out))
(provide (all-from-out "./AdminConfigurationInterface.rkt"))

(define AdminConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.admin.configuration.AdminConfiguration")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_contextConfigurationInterface JR.null])
    (define/public (jm_getFormData_1 _storeHashMap)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getFormData")
        (JR.send this jm_setContextConfigurationInterface_1 (ContextConfiguration.jnew_1 _storeHashMap)))))
    (define/public (jm_write_0)
    (let ([_contextConfigurationDomDocumentMapping JR.null][_cryptFileWriter JR.null])
      (let/ec jreturn
        (set! _contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.jnew_1 (JR.send this jm_getContextConfigurationInterface_0)))
        (set! _cryptFileWriter (CryptFileWriter.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (ContextConfigurationData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (ContextConfigurationData.jm_getInstance_0))))
        (JR.send _cryptFileWriter jm_write_2 (ContextConfigurationPathUtil.jm_getAbPath_1 (AdminConfigurationData.jstatic_CONTEXTNAME)) (JR.send _contextConfigurationDomDocumentMapping jm_toXmlDoc_0)))))
    (define/public (jm_getContextConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_contextConfigurationInterface this)))))
    (define/public (jm_setContextConfigurationInterface_1 _contextConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_contextConfigurationInterface this _contextConfigurationInterface))))))
(define (AdminConfiguration.jclassValue) AdminConfiguration%)
(JR.registerType "AdminConfiguration" AdminConfiguration%)

(define (AdminConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_contextConfigurationInterface this (JR.send (ContextConfigurationInterfaceFactory.jm_getInstance_0) jm_getInstance_1 (AdminConfigurationData.jstatic_CONTEXTNAME))))))
(define (AdminConfiguration.jnew_0)
  (define this (new AdminConfiguration% [jclass "AdminConfiguration"]))
  (AdminConfiguration.jinit_0 this)
  this)

(define (AdminConfiguration.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HttpServletRequest"))
         ((lambda (_request)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_getFormData_1 (JR.send (RequestParams.jnew_1 _request) jm_toHashMap_0))))) jp1)]
        [else
         ((lambda (_storeHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_getFormData_1 _storeHashMap)))) jp1)]))

(define (AdminConfiguration.jnew_1 jp1)
  (define this (new AdminConfiguration% [jclass "AdminConfiguration"]))
  (AdminConfiguration.jinit_1 this jp1)
  this)



