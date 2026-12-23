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
;; package org.allbinary.logic.system.security

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/licensing/AbeLicenseInterfaceFactory.rkt" (AbeLicenseInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/licensing/LicensingException.rkt" (LicensingException.jnew_1)])
(provide (all-defined-out))

(define AbKeys%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.AbKeys")
    (field [f_logUtil JR.null])
    (define/public (jm_getKey_2 _abeClientInformation _keyName)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Licensing Failure" this "getKey()" _e)
            (raise (LicensingException.jnew_1 "Unknown License Failure"))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Getting Key: " _keyName) this "getKey")
            (when (or (or (or (eq? (JR.compareTo _keyName "DirectX 8") 0) (eq? (JR.compareTo _keyName "DirectX") 0)) (eq? (JR.compareTo _keyName "Low Level") 0)) (eq? (JR.compareTo _keyName "System Drivers") 0))
                (begin
                (jreturn "Temp For Input Library")))
            (jreturn (JR.send (JR.send (AbeLicenseInterfaceFactory.jm_getInstance_0) jm_getLicenseInstance_1 _abeClientInformation) jm_getKey_1 _keyName))))))))
(define (AbKeys.jclassValue) AbKeys%)
(JR.registerType "AbKeys" AbKeys%)

(define AbKeys.jcell_instance 'jnone)
(define (AbKeys.jstatic_instance)
  (when (eq? AbKeys.jcell_instance 'jnone) (set! AbKeys.jcell_instance (AbKeys.jnew_0)))
  AbKeys.jcell_instance)
(define (AbKeys.jsetstatic_instance value) (set! AbKeys.jcell_instance value))

(define (AbKeys.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AbKeys.jnew_0)
  (define this (new AbKeys% [jclass "AbKeys"]))
  (AbKeys.jinit_0 this)
  this)

(define (AbKeys.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbKeys.jstatic_instance)))))



