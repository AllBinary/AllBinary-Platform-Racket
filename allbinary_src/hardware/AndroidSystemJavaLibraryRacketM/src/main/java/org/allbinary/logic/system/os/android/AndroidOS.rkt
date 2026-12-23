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
;; package org.allbinary.logic.system.os.android

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/system/os/GenericOperatingSystem.rkt")
(lazy-require ["../../../../../../org/allbinary/android/AndroidInfoFactory.rkt" (AndroidInfoFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./AndroidSystemProperties.rkt" (AndroidSystemProperties.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/system/os/GenericOperatingSystem.rkt"))

(define AndroidOS%
  (class GenericOperatingSystem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.android.AndroidOS")
    (field [f_stringBuffer JR.null])
    (field [f_DEVICE_ID JR.null])
    (field [f_DEVICE_SOFTWARE_VERSION JR.null])
    (field [f_LINE_1_NUMBER JR.null])
    (field [f_OUYA JR.null])
    (define/override (jm_isOverScan_0)
    (let ([_properties JR.null])
      (let/ec jreturn
        (set! _properties (AndroidSystemProperties.jm_getInstance_0))
        (when (>= (JR.indexOf (JR.send (JR.send _properties jm_getDevice_0) jm_toLowerCase_0) (JR.get-field f_OUYA this)) 0)
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_getOverScanXPercent_0)
    (let ()
      (let/ec jreturn
        (jreturn 90))))
    (define/override (jm_getOverScanYPercent_0)
    (let ()
      (let/ec jreturn
        (jreturn 90))))
    (define/override (jm_toString_0)
    (let ([_osBuffer JR.null])
      (let/ec jreturn
        (set! _osBuffer (StringMaker.jnew_0))
        (JR.send _osBuffer jm_append_1 (super jm_toString_0))
        (JR.send _osBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
        (JR.send _osBuffer jm_append_1 "Other System Info: \n")
        (JR.send _osBuffer jm_append_1 (JR.send (JR.get-field f_stringBuffer this) jm_toString_0))
        (jreturn (JR.send _osBuffer jm_toString_0)))))))
(define (AndroidOS.jclassValue) AndroidOS%)
(JR.registerType "AndroidOS" AndroidOS%)

(JR.registerClass! AndroidOS% GenericOperatingSystem% #f)

(define (AndroidOS.jinit_0 this)
  (GenericOperatingSystem.jinit_0 this)
    (set-field! f_stringBuffer this (StringMaker.jnew_0))
    (set-field! f_DEVICE_ID this "DeviceId")
    (set-field! f_DEVICE_SOFTWARE_VERSION this "DeviceSoftwareVersion")
    (set-field! f_LINE_1_NUMBER this "Line1Number")
    (set-field! f_OUYA this "ouya")
    (let ([_SDK_VERSION JR.null][_properties JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _SDK_VERSION (JR.send (AndroidInfoFactory.jm_getInstance_0) jm_getVersion_0))
        (when (> _SDK_VERSION 10)
            (begin
            (JR.set-field! f_scalable this #t)))
        (set! _properties (AndroidSystemProperties.jm_getInstance_0))
        (set! _commonStrings (CommonSeps.jm_getInstance_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_DEVICE_ID this))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getDeviceId_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_DEVICE_SOFTWARE_VERSION this))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getDeviceSoftwareVersion_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_LINE_1_NUMBER this))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getLine1Number_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "NetworkCountryIso")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getNetworkCountryIso_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "NetworkOperator")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getNetworkOperator_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "NetworkOperatorName")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getNetworkOperatorName_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "NetworkType")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_appendint_1 (JR.send _properties jm_getNetworkType_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "PhoneType")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_appendint_1 (JR.send _properties jm_getPhoneType_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "SimCountryIso")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getSimCountryIso_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "SimOperator")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getSimOperator_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "SimOperatorName")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getSimOperatorName_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "SimSerialNumber")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getSimSerialNumber_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "SubscriberId")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getSubscriberId_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "VoiceMailAlphaTag")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getVoiceMailAlphaTag_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "VoiceMailNumber")
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_EQUALS _commonStrings))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send _properties jm_getVoiceMailNumber_0))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE _commonStrings)))))
(define (AndroidOS.jnew_0)
  (JR.clinitChain GenericOperatingSystem%)
  (define this (new AndroidOS% [jclass "AndroidOS"]))
  (AndroidOS.jinit_0 this)
  this)



