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
;; package org.allbinary.logic.system.security.licensing.registration

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../../../../org/allbinary/canvas/SpecialMessageUtil.rkt" (SpecialMessageUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./RegistrationConfiguration.rkt" (RegistrationConfiguration.jm_getInstance_0)])
(lazy-require ["./XmlRpcRemoteLicenseRegistrationClient.rkt" (XmlRpcRemoteLicenseRegistrationClient.jnew_1)])
(provide (all-defined-out))

(define LicenseRegistrationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil")))
(define (LicenseRegistrationUtil.jclassValue) LicenseRegistrationUtil%)
(JR.registerType "LicenseRegistrationUtil" LicenseRegistrationUtil%)

(define (LicenseRegistrationUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LicenseRegistrationUtil.jnew_0)
  (define this (new LicenseRegistrationUtil% [jclass "LicenseRegistrationUtil"]))
  (LicenseRegistrationUtil.jinit_0 this)
  this)

(define (LicenseRegistrationUtil.jm_process_2 _abeClientInformation _registrationId)
    (let ([_commonStrings JR.null][_registrationConfiguration JR.null][_hashtable JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 "License Registration Exception" "LicenseRegistrationUtil" "License Registration" _e)))])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_START_LABEL (CommonLabels.jm_getInstance_0)) "License Registration") "LicenseRegistrationUtil" (JR.get-field f_PROCESS _commonStrings))
            (set! _registrationConfiguration (RegistrationConfiguration.jm_getInstance_0))
            (JR.send _registrationConfiguration jm_setRegistrationCode_1 _registrationId)
            (JR.send _registrationConfiguration jm_write_0)
            (set! _hashtable (JR.send _abeClientInformation jm_toHashtable_0))
            (JR.send _hashtable jm_put_2 (JR.get-field f_NAME (RegistrationConfiguration.jm_getInstance_0)) _registrationId)
            (JR.send _hashtable jm_put_2 "message" (JR.send (SpecialMessageUtil.jm_getInstance_0) jm_get_0))
            (JR.send (XmlRpcRemoteLicenseRegistrationClient.jnew_1 _abeClientInformation) jm_get_1 _hashtable)))))



