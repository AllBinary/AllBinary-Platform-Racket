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

(define ShippingHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.ShippingHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (ShippingHelperFactory.jstatic_FACTORYNAME) (ShippingHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (ShippingHelperFactory.jclassValue) ShippingHelperFactory%)
(JR.registerType "ShippingHelperFactory" ShippingHelperFactory%)

(define ShippingHelperFactory.jcell_CLASSNAME 'jnone)
(define (ShippingHelperFactory.jstatic_CLASSNAME)
  (when (eq? ShippingHelperFactory.jcell_CLASSNAME 'jnone) (set! ShippingHelperFactory.jcell_CLASSNAME "admin.taghelpers.ShippingHelper"))
  ShippingHelperFactory.jcell_CLASSNAME)
(define (ShippingHelperFactory.jsetstatic_CLASSNAME value) (set! ShippingHelperFactory.jcell_CLASSNAME value))

(define ShippingHelperFactory.jcell_FACTORYNAME 'jnone)
(define (ShippingHelperFactory.jstatic_FACTORYNAME)
  (when (eq? ShippingHelperFactory.jcell_FACTORYNAME 'jnone) (set! ShippingHelperFactory.jcell_FACTORYNAME "ShippingHelperFactory"))
  ShippingHelperFactory.jcell_FACTORYNAME)
(define (ShippingHelperFactory.jsetstatic_FACTORYNAME value) (set! ShippingHelperFactory.jcell_FACTORYNAME value))

(define (ShippingHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ShippingHelperFactory.jnew_0)
  (define this (new ShippingHelperFactory% [jclass "ShippingHelperFactory"]))
  (ShippingHelperFactory.jinit_0 this)
  this)



