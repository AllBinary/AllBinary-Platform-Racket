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
;; package org.allbinary

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/lang/Integer.rkt")
(lazy-require ["../../org/allbinary/business/init/LicenseInitInfoUtil.rkt" (LicenseInitInfoUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/PartnerIdentifierFileUtil.rkt" (PartnerIdentifierFileUtil.jm_getInstance_0)])
(lazy-require ["./AndroidResources.rkt" (AndroidResources.jm_getInstance_0)])
(provide (all-defined-out))

(define AllBinaryAndroidGameInitializationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.AllBinaryAndroidGameInitializationUtil")))
(define (AllBinaryAndroidGameInitializationUtil.jclassValue) AllBinaryAndroidGameInitializationUtil%)
(JR.registerType "AllBinaryAndroidGameInitializationUtil" AllBinaryAndroidGameInitializationUtil%)

(define (AllBinaryAndroidGameInitializationUtil.jinit_0 this)
  (void))
(define (AllBinaryAndroidGameInitializationUtil.jnew_0)
  (define this (new AllBinaryAndroidGameInitializationUtil% [jclass "AllBinaryAndroidGameInitializationUtil"]))
  (AllBinaryAndroidGameInitializationUtil.jinit_0 this)
  this)

(define (AllBinaryAndroidGameInitializationUtil.jm_init_0)
    (let ([_resourceUtil JR.null][_androidResources JR.null][_licenseInitInfoUtil JR.null])
      (let/ec jreturn
        (set! _resourceUtil (ResourceUtil.jm_getInstance_0))
        (set! _androidResources (AndroidResources.jm_getInstance_0))
        (set! _licenseInitInfoUtil (LicenseInitInfoUtil.jm_getInstance_0))
        (JR.send _resourceUtil jm_addResource_2 (JR.get-field f_INITFILENAME _licenseInitInfoUtil) (Integer.jm_valueOf_1 (JR.get-field f_licenseinitdata (JR.get-field f_raw _androidResources))))
        (JR.send _resourceUtil jm_addResource_2 (JR.get-field f_FILE_NAME (PartnerIdentifierFileUtil.jm_getInstance_0)) (Integer.jm_valueOf_1 (JR.get-field f_partner (JR.get-field f_raw _androidResources))))
        (JR.send _resourceUtil jm_addResource_2 (JR.get-field f_ABOUT _licenseInitInfoUtil) (Integer.jm_valueOf_1 (JR.get-field f_about (JR.get-field f_raw _androidResources)))))))



