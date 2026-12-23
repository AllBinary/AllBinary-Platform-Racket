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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./ClientInformation.rkt")
(lazy-require ["../../../../../../org/allbinary/business/init/LicenseInitInfoUtil.rkt" (LicenseInitInfoUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/OperatingSystemFactory.rkt" (OperatingSystemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ClientInformation.rkt"))

; This is the information sent to the license server
(define AbeClientInformation%
  (class ClientInformation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.AbeClientInformation")
    (field [f_logUtil JR.null])
    (define/override (jm_init_0)
    (let ([_licenseInitInfo JR.null][_stringValidationUtil JR.null][_NONE JR.null][_commonStrings JR.null][_logUtil JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings) _e)))])
            (JR.send this jm_setOperatingSystemInterface_1 (JR.send (OperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0))
            (set! _licenseInitInfo (JR.send (LicenseInitInfoUtil.jm_getInstance_0) jm_read_0))
            (JR.send this jm_setLicenseId_1 (JR.send _licenseInitInfo jm_getLicenseId_0))
            (JR.send this jm_setLicenseServers_1 (JR.send _licenseInitInfo jm_getServerList_0))
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (when (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send this jm_getLicenseId_0))
                (begin
                (set! _NONE "No License Id")
                (JR.send this jm_setLicenseId_1 _NONE)))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Special Name: ") jm_append_1 (JR.send this jm_getSpecialName_0)) jm_toString_0) this (JR.get-field f_CONSTRUCTOR _commonStrings))))))))
(define (AbeClientInformation.jclassValue) AbeClientInformation%)
(JR.registerType "AbeClientInformation" AbeClientInformation%)

(JR.registerClass! AbeClientInformation% ClientInformation% #f)

(define (AbeClientInformation.jinit_4 this _name _version _specialName _shortName)
  (ClientInformation.jinit_4 this _name _version _specialName _shortName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (AbeClientInformation.jnew_4 _name _version _specialName _shortName)
  (JR.clinitChain ClientInformation%)
  (define this (new AbeClientInformation% [jclass "AbeClientInformation"]))
  (AbeClientInformation.jinit_4 this _name _version _specialName _shortName)
  this)



