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
;; package org.allbinary.osgi

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../org/osgi/framework/NullServiceReferenceFactory.rkt" (NullServiceReferenceFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define OSGIActivatorUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.osgi.OSGIActivatorUtil")))
(define (OSGIActivatorUtil.jclassValue) OSGIActivatorUtil%)
(JR.registerType "OSGIActivatorUtil" OSGIActivatorUtil%)

(define (OSGIActivatorUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (OSGIActivatorUtil.jnew_0)
  (define this (new OSGIActivatorUtil% [jclass "OSGIActivatorUtil"]))
  (OSGIActivatorUtil.jinit_0 this)
  this)

(define (OSGIActivatorUtil.jm_registerAsService_3 _bundleContext _anyType _serviceName)
    (let ()
      (let/ec jreturn
        (OSGIActivatorUtil.jm_registerAsService_4 _bundleContext _anyType _serviceName (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0)))))

(define (OSGIActivatorUtil.jm_registerAsService_4 _bundleContext _anyType _serviceName _properties)
    (let ([_serviceRegistration JR.null][_serviceReference JR.null])
      (let/ec jreturn
        (set! _serviceRegistration (JR.send _bundleContext jm_registerService_3 _serviceName _anyType _properties))
        (set! _serviceReference (JR.send _serviceRegistration jm_getReference_0))
        (set! _serviceReference (JR.send _bundleContext jm_getServiceReference_1 _serviceName))
        (when (eq? _serviceReference (JR.get-field f_NULL_SERVICE_REFERENCE (NullServiceReferenceFactory.jm_getInstance_0)))
            (begin
            (raise (JR.newException "Exception" "No Such Service Reference")))))))



