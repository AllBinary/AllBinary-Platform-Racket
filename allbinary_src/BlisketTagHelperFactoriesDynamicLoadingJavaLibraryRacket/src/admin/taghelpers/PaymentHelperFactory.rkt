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

(define PaymentHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (PaymentHelperFactory.jstatic_FACTORYNAME) (PaymentHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (PaymentHelperFactory.jclassValue) PaymentHelperFactory%)
(JR.registerType "PaymentHelperFactory" PaymentHelperFactory%)

(define PaymentHelperFactory.jcell_CLASSNAME 'jnone)
(define (PaymentHelperFactory.jstatic_CLASSNAME)
  (when (eq? PaymentHelperFactory.jcell_CLASSNAME 'jnone) (set! PaymentHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentHelper"))
  PaymentHelperFactory.jcell_CLASSNAME)
(define (PaymentHelperFactory.jsetstatic_CLASSNAME value) (set! PaymentHelperFactory.jcell_CLASSNAME value))

(define PaymentHelperFactory.jcell_FACTORYNAME 'jnone)
(define (PaymentHelperFactory.jstatic_FACTORYNAME)
  (when (eq? PaymentHelperFactory.jcell_FACTORYNAME 'jnone) (set! PaymentHelperFactory.jcell_FACTORYNAME "PaymentHelperFactory"))
  PaymentHelperFactory.jcell_FACTORYNAME)
(define (PaymentHelperFactory.jsetstatic_FACTORYNAME value) (set! PaymentHelperFactory.jcell_FACTORYNAME value))

(define (PaymentHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PaymentHelperFactory.jnew_0)
  (define this (new PaymentHelperFactory% [jclass "PaymentHelperFactory"]))
  (PaymentHelperFactory.jinit_0 this)
  this)



