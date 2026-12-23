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

(define PaymentGatewayHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentGatewayHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (PaymentGatewayHelperFactory.jstatic_FACTORYNAME) (PaymentGatewayHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (PaymentGatewayHelperFactory.jclassValue) PaymentGatewayHelperFactory%)
(JR.registerType "PaymentGatewayHelperFactory" PaymentGatewayHelperFactory%)

(define PaymentGatewayHelperFactory.jcell_CLASSNAME 'jnone)
(define (PaymentGatewayHelperFactory.jstatic_CLASSNAME)
  (when (eq? PaymentGatewayHelperFactory.jcell_CLASSNAME 'jnone) (set! PaymentGatewayHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentGatewayHelper"))
  PaymentGatewayHelperFactory.jcell_CLASSNAME)
(define (PaymentGatewayHelperFactory.jsetstatic_CLASSNAME value) (set! PaymentGatewayHelperFactory.jcell_CLASSNAME value))

(define PaymentGatewayHelperFactory.jcell_FACTORYNAME 'jnone)
(define (PaymentGatewayHelperFactory.jstatic_FACTORYNAME)
  (when (eq? PaymentGatewayHelperFactory.jcell_FACTORYNAME 'jnone) (set! PaymentGatewayHelperFactory.jcell_FACTORYNAME "PaymentGatewayFactory"))
  PaymentGatewayHelperFactory.jcell_FACTORYNAME)
(define (PaymentGatewayHelperFactory.jsetstatic_FACTORYNAME value) (set! PaymentGatewayHelperFactory.jcell_FACTORYNAME value))

(define (PaymentGatewayHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PaymentGatewayHelperFactory.jnew_0)
  (define this (new PaymentGatewayHelperFactory% [jclass "PaymentGatewayHelperFactory"]))
  (PaymentGatewayHelperFactory.jinit_0 this)
  this)



