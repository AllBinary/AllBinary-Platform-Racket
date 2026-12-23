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

(define PaymentTransactionResultHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentTransactionResultHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (PaymentTransactionResultHelperFactory.jstatic_FACTORYNAME) (PaymentTransactionResultHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (PaymentTransactionResultHelperFactory.jclassValue) PaymentTransactionResultHelperFactory%)
(JR.registerType "PaymentTransactionResultHelperFactory" PaymentTransactionResultHelperFactory%)

(define PaymentTransactionResultHelperFactory.jcell_CLASSNAME 'jnone)
(define (PaymentTransactionResultHelperFactory.jstatic_CLASSNAME)
  (when (eq? PaymentTransactionResultHelperFactory.jcell_CLASSNAME 'jnone) (set! PaymentTransactionResultHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentTransactionResultHelper"))
  PaymentTransactionResultHelperFactory.jcell_CLASSNAME)
(define (PaymentTransactionResultHelperFactory.jsetstatic_CLASSNAME value) (set! PaymentTransactionResultHelperFactory.jcell_CLASSNAME value))

(define PaymentTransactionResultHelperFactory.jcell_FACTORYNAME 'jnone)
(define (PaymentTransactionResultHelperFactory.jstatic_FACTORYNAME)
  (when (eq? PaymentTransactionResultHelperFactory.jcell_FACTORYNAME 'jnone) (set! PaymentTransactionResultHelperFactory.jcell_FACTORYNAME "PaymentTransactionResultFactory"))
  PaymentTransactionResultHelperFactory.jcell_FACTORYNAME)
(define (PaymentTransactionResultHelperFactory.jsetstatic_FACTORYNAME value) (set! PaymentTransactionResultHelperFactory.jcell_FACTORYNAME value))

(define (PaymentTransactionResultHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PaymentTransactionResultHelperFactory.jnew_0)
  (define this (new PaymentTransactionResultHelperFactory% [jclass "PaymentTransactionResultHelperFactory"]))
  (PaymentTransactionResultHelperFactory.jinit_0 this)
  this)



