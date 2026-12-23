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
  "../../../../../../java/io/IOException.rkt"
  "../../../../../../java/util/Calendar.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/licensing/client/AbeLicenseClient.rkt" (AbeLicenseClient.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./LicensingException.rkt" (LicensingException.jnew_1)])
(lazy-require ["./AbeNoLicense.rkt" (AbeNoLicense.jm_getInstance_0)])
(lazy-require ["./AbeClientInformationData.rkt" (AbeClientInformationData.jm_getInstance_0)])
(provide (all-defined-out))

(define AbeLicenseInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_time 0])
    (field [f_check #f])
    (field [f_checkPeriod 0])
    (field [f_abeLicenseInterface JR.null])
    (define/public (jm_getLicenseInstance_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (if (JR.send this jm_isTimeToGetKey_0)
            (begin
            (jreturn (JR.send this jm_get_1 _abeClientInformation)))
            (begin
            (jreturn (JR.get-field f_abeLicenseInterface this)))))))
    (define/public (jm_get_1 _abeClientInformation)
    (let ([_licenseClient JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "IOException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Licensing IO Error" this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)
            (raise (LicensingException.jnew_1 "License Server Connection Error"))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Licensing Failure" this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)
            (raise (LicensingException.jnew_1 (JR.concat "Unknown License Failure: " (JR.javaClass this))))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Getting Keys" this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
            (JR.set-field! f_abeLicenseInterface this (AbeNoLicense.jm_getInstance_0))
            (set! _licenseClient (AbeLicenseClient.jnew_0))
            (JR.set-field! f_abeLicenseInterface this (JR.send _licenseClient jm_get_1 _abeClientInformation))
            (when (not (JR.null? (JR.get-field f_abeLicenseInterface this)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Default Key: " (JR.send (JR.get-field f_abeLicenseInterface this) jm_getKey_1 (JR.get-field f_KEY (AbeClientInformationData.jm_getInstance_0)))) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))))
            (jreturn (JR.get-field f_abeLicenseInterface this))))))
    (define/public (jm_isTimeToGetKey_0)
    (let ([_calendar JR.null][_currentTime JR.null])
      (let/ec jreturn
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _currentTime (JR.send _calendar jm_getTimeInMillis_0))
        (if (or (or (or (or (JR.null? (JR.get-field f_abeLicenseInterface this)) (eq? (JR.get-field f_abeLicenseInterface this) (AbeNoLicense.jm_getInstance_0))) (not (JR.send (JR.get-field f_abeLicenseInterface this) jm_hasKey_0))) (JR.send this jm_isCheck_0)) (> (JR.i64 (- _currentTime (JR.get-field f_checkPeriod this))) (JR.get-field f_time this)))
            (begin
            (JR.set-field! f_abeLicenseInterface this JR.null)
            (JR.set-field! f_time this _currentTime)
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_setCheck_1 _check)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_check this _check))))
    (define/public (jm_isCheck_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_check this)))))))
(define (AbeLicenseInterfaceFactory.jclassValue) AbeLicenseInterfaceFactory%)
(JR.registerType "AbeLicenseInterfaceFactory" AbeLicenseInterfaceFactory%)

(define AbeLicenseInterfaceFactory.jcell_SINGLETON 'jnone)
(define (AbeLicenseInterfaceFactory.jstatic_SINGLETON)
  (when (eq? AbeLicenseInterfaceFactory.jcell_SINGLETON 'jnone) (set! AbeLicenseInterfaceFactory.jcell_SINGLETON (AbeLicenseInterfaceFactory.jnew_0)))
  AbeLicenseInterfaceFactory.jcell_SINGLETON)
(define (AbeLicenseInterfaceFactory.jsetstatic_SINGLETON value) (set! AbeLicenseInterfaceFactory.jcell_SINGLETON value))

(define (AbeLicenseInterfaceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_time this 0)
    (set-field! f_check this #f)
    (set-field! f_checkPeriod this 36000000)
    (set-field! f_abeLicenseInterface this JR.null)
    (let ()
      (let/ec jreturn (void))))
(define (AbeLicenseInterfaceFactory.jnew_0)
  (define this (new AbeLicenseInterfaceFactory% [jclass "AbeLicenseInterfaceFactory"]))
  (AbeLicenseInterfaceFactory.jinit_0 this)
  this)

(define (AbeLicenseInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbeLicenseInterfaceFactory.jstatic_SINGLETON)))))



