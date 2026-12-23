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
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../android/os/Build.rkt" (Build.jstatic_BOARD Build.jstatic_BRAND Build.jstatic_DEVICE Build.jstatic_FINGERPRINT Build.jstatic_HOST Build.jstatic_ID Build.jstatic_MODEL Build.jstatic_PRODUCT Build.jstatic_TAGS Build.jstatic_TIME Build.jstatic_TYPE Build.jstatic_USER)])
(lazy-require ["../../../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define AndroidSystemProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.android.AndroidSystemProperties")
    (field [f_commonStrings JR.null])
    (define/public (jm_getDeviceId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_getDeviceSoftwareVersion_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getLine1Number_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getNetworkCountryIso_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getNetworkOperator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getNetworkOperatorName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getSimCountryIso_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getSimOperator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getSimOperatorName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getSimSerialNumber_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getSubscriberId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getVoiceMailAlphaTag_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getVoiceMailNumber_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_DISABLE (JR.get-field f_commonStrings this))))))
    (define/public (jm_getNetworkType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_getPhoneType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_getBoard_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_BOARD)))))
    (define/public (jm_getBrand_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_BRAND)))))
    (define/public (jm_getDevice_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_DEVICE)))))
    (define/public (jm_getFingerprint_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_FINGERPRINT)))))
    (define/public (jm_getHost_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_HOST)))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_ID)))))
    (define/public (jm_getModel_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_MODEL)))))
    (define/public (jm_getProduct_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_PRODUCT)))))
    (define/public (jm_getTags_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_TAGS)))))
    (define/public (jm_getTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_TIME)))))
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_TYPE)))))
    (define/public (jm_getUser_0)
    (let ()
      (let/ec jreturn
        (jreturn (Build.jstatic_USER)))))))
(define (AndroidSystemProperties.jclassValue) AndroidSystemProperties%)
(JR.registerType "AndroidSystemProperties" AndroidSystemProperties%)

(define AndroidSystemProperties.jcell_SINGLETON 'jnone)
(define (AndroidSystemProperties.jstatic_SINGLETON)
  (when (eq? AndroidSystemProperties.jcell_SINGLETON 'jnone) (set! AndroidSystemProperties.jcell_SINGLETON (AndroidSystemProperties.jnew_1 (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0))))
  AndroidSystemProperties.jcell_SINGLETON)
(define (AndroidSystemProperties.jsetstatic_SINGLETON value) (set! AndroidSystemProperties.jcell_SINGLETON value))

(define (AndroidSystemProperties.jinit_1 this _context)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AndroidSystemProperties.jnew_1 _context)
  (define this (new AndroidSystemProperties% [jclass "AndroidSystemProperties"]))
  (AndroidSystemProperties.jinit_1 this _context)
  this)

(define (AndroidSystemProperties.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AndroidSystemProperties.jstatic_SINGLETON)))))



