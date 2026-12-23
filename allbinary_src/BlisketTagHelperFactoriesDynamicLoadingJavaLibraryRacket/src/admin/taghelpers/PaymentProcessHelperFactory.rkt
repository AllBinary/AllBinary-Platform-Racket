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

(define PaymentProcessHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentProcessHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (PaymentProcessHelperFactory.jstatic_FACTORYNAME) (PaymentProcessHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (PaymentProcessHelperFactory.jclassValue) PaymentProcessHelperFactory%)
(JR.registerType "PaymentProcessHelperFactory" PaymentProcessHelperFactory%)

(define PaymentProcessHelperFactory.jcell_CLASSNAME 'jnone)
(define (PaymentProcessHelperFactory.jstatic_CLASSNAME)
  (when (eq? PaymentProcessHelperFactory.jcell_CLASSNAME 'jnone) (set! PaymentProcessHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentProcessHelper"))
  PaymentProcessHelperFactory.jcell_CLASSNAME)
(define (PaymentProcessHelperFactory.jsetstatic_CLASSNAME value) (set! PaymentProcessHelperFactory.jcell_CLASSNAME value))

(define PaymentProcessHelperFactory.jcell_FACTORYNAME 'jnone)
(define (PaymentProcessHelperFactory.jstatic_FACTORYNAME)
  (when (eq? PaymentProcessHelperFactory.jcell_FACTORYNAME 'jnone) (set! PaymentProcessHelperFactory.jcell_FACTORYNAME "PaymentProcessFactory"))
  PaymentProcessHelperFactory.jcell_FACTORYNAME)
(define (PaymentProcessHelperFactory.jsetstatic_FACTORYNAME value) (set! PaymentProcessHelperFactory.jcell_FACTORYNAME value))

(define (PaymentProcessHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PaymentProcessHelperFactory.jnew_0)
  (define this (new PaymentProcessHelperFactory% [jclass "PaymentProcessHelperFactory"]))
  (PaymentProcessHelperFactory.jinit_0 this)
  this)



