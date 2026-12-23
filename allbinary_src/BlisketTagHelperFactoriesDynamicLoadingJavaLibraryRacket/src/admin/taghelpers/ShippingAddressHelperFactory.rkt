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

(define ShippingAddressHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.ShippingAddressHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (ShippingAddressHelperFactory.jstatic_FACTORYNAME) (ShippingAddressHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (ShippingAddressHelperFactory.jclassValue) ShippingAddressHelperFactory%)
(JR.registerType "ShippingAddressHelperFactory" ShippingAddressHelperFactory%)

(define ShippingAddressHelperFactory.jcell_CLASSNAME 'jnone)
(define (ShippingAddressHelperFactory.jstatic_CLASSNAME)
  (when (eq? ShippingAddressHelperFactory.jcell_CLASSNAME 'jnone) (set! ShippingAddressHelperFactory.jcell_CLASSNAME "admin.taghelpers.ShippingAddressHelper"))
  ShippingAddressHelperFactory.jcell_CLASSNAME)
(define (ShippingAddressHelperFactory.jsetstatic_CLASSNAME value) (set! ShippingAddressHelperFactory.jcell_CLASSNAME value))

(define ShippingAddressHelperFactory.jcell_FACTORYNAME 'jnone)
(define (ShippingAddressHelperFactory.jstatic_FACTORYNAME)
  (when (eq? ShippingAddressHelperFactory.jcell_FACTORYNAME 'jnone) (set! ShippingAddressHelperFactory.jcell_FACTORYNAME "ShippingAddressHelperFactory"))
  ShippingAddressHelperFactory.jcell_FACTORYNAME)
(define (ShippingAddressHelperFactory.jsetstatic_FACTORYNAME value) (set! ShippingAddressHelperFactory.jcell_FACTORYNAME value))

(define (ShippingAddressHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ShippingAddressHelperFactory.jnew_0)
  (define this (new ShippingAddressHelperFactory% [jclass "ShippingAddressHelperFactory"]))
  (ShippingAddressHelperFactory.jinit_0 this)
  this)



