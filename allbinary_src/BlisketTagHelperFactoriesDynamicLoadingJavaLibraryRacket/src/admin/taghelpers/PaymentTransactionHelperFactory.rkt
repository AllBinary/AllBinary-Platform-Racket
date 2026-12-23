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

(define PaymentTransactionHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentTransactionHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (PaymentTransactionHelperFactory.jstatic_FACTORYNAME) (PaymentTransactionHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (PaymentTransactionHelperFactory.jclassValue) PaymentTransactionHelperFactory%)
(JR.registerType "PaymentTransactionHelperFactory" PaymentTransactionHelperFactory%)

(define PaymentTransactionHelperFactory.jcell_CLASSNAME 'jnone)
(define (PaymentTransactionHelperFactory.jstatic_CLASSNAME)
  (when (eq? PaymentTransactionHelperFactory.jcell_CLASSNAME 'jnone) (set! PaymentTransactionHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentTransactionHelper"))
  PaymentTransactionHelperFactory.jcell_CLASSNAME)
(define (PaymentTransactionHelperFactory.jsetstatic_CLASSNAME value) (set! PaymentTransactionHelperFactory.jcell_CLASSNAME value))

(define PaymentTransactionHelperFactory.jcell_FACTORYNAME 'jnone)
(define (PaymentTransactionHelperFactory.jstatic_FACTORYNAME)
  (when (eq? PaymentTransactionHelperFactory.jcell_FACTORYNAME 'jnone) (set! PaymentTransactionHelperFactory.jcell_FACTORYNAME "PaymentTransactionFactory"))
  PaymentTransactionHelperFactory.jcell_FACTORYNAME)
(define (PaymentTransactionHelperFactory.jsetstatic_FACTORYNAME value) (set! PaymentTransactionHelperFactory.jcell_FACTORYNAME value))

(define (PaymentTransactionHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PaymentTransactionHelperFactory.jnew_0)
  (define this (new PaymentTransactionHelperFactory% [jclass "PaymentTransactionHelperFactory"]))
  (PaymentTransactionHelperFactory.jinit_0 this)
  this)



