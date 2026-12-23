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
;; package org.allbinary.logic.system.security.licensing.client

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/init/LicenseInitInfoUtil.rkt" (LicenseInitInfoUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./XmlRpcAbeLicenseRetrievalClient.rkt" (XmlRpcAbeLicenseRetrievalClient.jnew_1)])
(provide (all-defined-out))

(define AbeLicenseClient%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.client.AbeLicenseClient")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_MINSERVERS 0])
    (define/public (jm_get_1 _abeClientInformation)
    (let ([_xmlRpcAbeLicenseClient JR.null][_abeLicenseInterface JR.null][_licenseId JR.null][_servers JR.null][_isNewLicenseId JR.null][_isBetterServerList JR.null][_stringValidationUtil JR.null][_initInfo JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
            (set! _xmlRpcAbeLicenseClient (XmlRpcAbeLicenseRetrievalClient.jnew_1 _abeClientInformation))
            (set! _abeLicenseInterface (JR.send _xmlRpcAbeLicenseClient jm_get_1 JR.null))
            (set! _licenseId (JR.send _abeLicenseInterface jm_getLicenseId_0))
            (set! _servers (JR.send _abeLicenseInterface jm_getServers_0))
            (set! _isNewLicenseId #f)
            (set! _isBetterServerList #f)
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (when (and (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send _abeClientInformation jm_getLicenseId_0)) (not (JR.send _abeClientInformation jm_isSameId_1 _licenseId)))
                (begin
                (set! _isNewLicenseId #t)))
            (when (and (>= (JR.send _servers jm_size_0) (JR.get-field f_MINSERVERS this)) (JR.send _abeClientInformation jm_isLargerOrDifferentServerList_1 _servers))
                (begin
                (set! _isBetterServerList #t)))
            (when (or _isBetterServerList _isNewLicenseId)
                (begin
                (set! _initInfo (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_read_0))
                (JR.send _initInfo jm_setLicenseId_1 _licenseId)
                (JR.send _initInfo jm_setServerList_1 _servers)
                (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_write_1 _initInfo)
                (JR.send _abeClientInformation jm_init_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
            (jreturn _abeLicenseInterface)))))))
(define (AbeLicenseClient.jclassValue) AbeLicenseClient%)
(JR.registerType "AbeLicenseClient" AbeLicenseClient%)

(define (AbeLicenseClient.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_MINSERVERS this 3)
    (let ()
      (let/ec jreturn (void))))
(define (AbeLicenseClient.jnew_0)
  (define this (new AbeLicenseClient% [jclass "AbeLicenseClient"]))
  (AbeLicenseClient.jinit_0 this)
  this)



