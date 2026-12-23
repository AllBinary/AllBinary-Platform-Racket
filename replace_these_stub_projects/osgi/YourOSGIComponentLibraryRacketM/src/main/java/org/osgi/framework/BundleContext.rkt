#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Dictionary.rkt")
(provide (all-defined-out))

(define BundleContext%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.BundleContext")
    (define/public (jm_getBundles_0)
      (raise (JR.newException "AbstractMethodError" "getBundles")))
    (define/public (jm_installBundle_1 _location)
      (raise (JR.newException "AbstractMethodError" "installBundle")))
    (define/public (jm_registerService_3 _clazz _service _properties)
      (raise (JR.newException "AbstractMethodError" "registerService")))
    (define/public (jm_getService_1 _reference)
      (raise (JR.newException "AbstractMethodError" "getService")))
    (define/public (jm_getServiceReferences_2 _clazz _filter)
      (raise (JR.newException "AbstractMethodError" "getServiceReferences")))
    (define/public (jm_getServiceReference_1 _clazz)
      (raise (JR.newException "AbstractMethodError" "getServiceReference")))))
(define (BundleContext.jclassValue) BundleContext%)
(JR.registerType "BundleContext" BundleContext%)

(define (BundleContext.jinit_0 this)
  (void))
(define (BundleContext.jnew_0)
  (define this (new BundleContext% [jclass "BundleContext"]))
  (BundleContext.jinit_0 this)
  this)



