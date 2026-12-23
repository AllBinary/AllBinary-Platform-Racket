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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./TagHelperFactoryInterface.rkt")
(lazy-require ["./HelperFactory.rkt" (HelperFactory.jm_getInstance_4)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelperFactoryInterface.rkt"))

(define BillingAddressHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BillingAddressHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (BillingAddressHelperFactory.jstatic_FACTORYNAME) (BillingAddressHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (BillingAddressHelperFactory.jclassValue) BillingAddressHelperFactory%)
(JR.registerType "BillingAddressHelperFactory" BillingAddressHelperFactory%)

(define BillingAddressHelperFactory.jcell_CLASSNAME 'jnone)
(define (BillingAddressHelperFactory.jstatic_CLASSNAME)
  (when (eq? BillingAddressHelperFactory.jcell_CLASSNAME 'jnone) (set! BillingAddressHelperFactory.jcell_CLASSNAME "admin.taghelpers.BillingAddressHelper"))
  BillingAddressHelperFactory.jcell_CLASSNAME)
(define (BillingAddressHelperFactory.jsetstatic_CLASSNAME value) (set! BillingAddressHelperFactory.jcell_CLASSNAME value))

(define BillingAddressHelperFactory.jcell_FACTORYNAME 'jnone)
(define (BillingAddressHelperFactory.jstatic_FACTORYNAME)
  (when (eq? BillingAddressHelperFactory.jcell_FACTORYNAME 'jnone) (set! BillingAddressHelperFactory.jcell_FACTORYNAME "BillingAddressHelperFactory"))
  BillingAddressHelperFactory.jcell_FACTORYNAME)
(define (BillingAddressHelperFactory.jsetstatic_FACTORYNAME value) (set! BillingAddressHelperFactory.jcell_FACTORYNAME value))

(define (BillingAddressHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BillingAddressHelperFactory.jnew_0)
  (define this (new BillingAddressHelperFactory% [jclass "BillingAddressHelperFactory"]))
  (BillingAddressHelperFactory.jinit_0 this)
  this)



