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

(define OrderItemsHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.OrderItemsHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (OrderItemsHelperFactory.jstatic_FACTORYNAME) (OrderItemsHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (OrderItemsHelperFactory.jclassValue) OrderItemsHelperFactory%)
(JR.registerType "OrderItemsHelperFactory" OrderItemsHelperFactory%)

(define OrderItemsHelperFactory.jcell_CLASSNAME 'jnone)
(define (OrderItemsHelperFactory.jstatic_CLASSNAME)
  (when (eq? OrderItemsHelperFactory.jcell_CLASSNAME 'jnone) (set! OrderItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderItemsHelper"))
  OrderItemsHelperFactory.jcell_CLASSNAME)
(define (OrderItemsHelperFactory.jsetstatic_CLASSNAME value) (set! OrderItemsHelperFactory.jcell_CLASSNAME value))

(define OrderItemsHelperFactory.jcell_FACTORYNAME 'jnone)
(define (OrderItemsHelperFactory.jstatic_FACTORYNAME)
  (when (eq? OrderItemsHelperFactory.jcell_FACTORYNAME 'jnone) (set! OrderItemsHelperFactory.jcell_FACTORYNAME "OrderItemsHelperFactory"))
  OrderItemsHelperFactory.jcell_FACTORYNAME)
(define (OrderItemsHelperFactory.jsetstatic_FACTORYNAME value) (set! OrderItemsHelperFactory.jcell_FACTORYNAME value))

(define (OrderItemsHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (OrderItemsHelperFactory.jnew_0)
  (define this (new OrderItemsHelperFactory% [jclass "OrderItemsHelperFactory"]))
  (OrderItemsHelperFactory.jinit_0 this)
  this)



