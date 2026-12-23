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
;; package org.allbinary.bundle.logic.preloader

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/osgi/framework/BundleActivator.rkt")
(lazy-require ["../../../../../org/allbinary/bundle/logic/system/loader/CryptServiceFactory.rkt" (CryptServiceFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/osgi/framework/BundleActivator.rkt"))

(define AllBinaryPreloaderActivator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_start_1 _context)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "start" _e)
            (raise _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "start")
            (set! AllBinaryPreloaderActivator.jcell_context _context)
            (JR.send this jm_registerAsService_0)))))
    (define/public (jm_registerAsService_0)
    (let ([_properties JR.null][_serviceRegistration JR.null][_serviceReference JR.null])
      (let/ec jreturn
        (set! _properties (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
        (set! _serviceRegistration (JR.send (AllBinaryPreloaderActivator.jstatic_context) jm_registerService_3 (AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME) (CryptServiceFactory.jnew_0) _properties))
        (set! _serviceReference (JR.send _serviceRegistration jm_getReference_0))
        (set! _serviceReference (JR.send (AllBinaryPreloaderActivator.jstatic_context) jm_getServiceReference_1 (AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME)))
        (when (JR.null? _serviceReference)
            (begin
            (raise (JR.newException "Exception" "No Such Service Reference")))))))
    (define/public (jm_stop_1 _context)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "stop"))))))
(define (AllBinaryPreloaderActivator.jclassValue) AllBinaryPreloaderActivator%)
(JR.registerType "AllBinaryPreloaderActivator" AllBinaryPreloaderActivator%)

(define AllBinaryPreloaderActivator.jcell_context 'jnone)
(define (AllBinaryPreloaderActivator.jstatic_context)
  (when (eq? AllBinaryPreloaderActivator.jcell_context 'jnone) (set! AllBinaryPreloaderActivator.jcell_context JR.null))
  AllBinaryPreloaderActivator.jcell_context)
(define (AllBinaryPreloaderActivator.jsetstatic_context value) (set! AllBinaryPreloaderActivator.jcell_context value))

(define AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME 'jnone)
(define (AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME)
  (when (eq? AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME 'jnone) (set! AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME "bundle.abcs.logic.system.loader.CryptService"))
  AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME)
(define (AllBinaryPreloaderActivator.jsetstatic_CRYPT_REGISTRY_NAME value) (set! AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME value))

(define (AllBinaryPreloaderActivator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AllBinaryPreloaderActivator.jnew_0)
  (define this (new AllBinaryPreloaderActivator% [jclass "AllBinaryPreloaderActivator"]))
  (AllBinaryPreloaderActivator.jinit_0 this)
  this)

(define (AllBinaryPreloaderActivator.jm_getBundleContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinaryPreloaderActivator.jstatic_context)))))



