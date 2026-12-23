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

(define OrderItemsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.OrderItemsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (OrderItemsRequestHelperFactory.jstatic_FACTORYNAME) (OrderItemsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (OrderItemsRequestHelperFactory.jclassValue) OrderItemsRequestHelperFactory%)
(JR.registerType "OrderItemsRequestHelperFactory" OrderItemsRequestHelperFactory%)

(define OrderItemsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (OrderItemsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? OrderItemsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! OrderItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderItemsRequestHelper"))
  OrderItemsRequestHelperFactory.jcell_CLASSNAME)
(define (OrderItemsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! OrderItemsRequestHelperFactory.jcell_CLASSNAME value))

(define OrderItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (OrderItemsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? OrderItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! OrderItemsRequestHelperFactory.jcell_FACTORYNAME "OrderItemsRequestHelperFactory"))
  OrderItemsRequestHelperFactory.jcell_FACTORYNAME)
(define (OrderItemsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! OrderItemsRequestHelperFactory.jcell_FACTORYNAME value))

(define (OrderItemsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (OrderItemsRequestHelperFactory.jnew_0)
  (define this (new OrderItemsRequestHelperFactory% [jclass "OrderItemsRequestHelperFactory"]))
  (OrderItemsRequestHelperFactory.jinit_0 this)
  this)



