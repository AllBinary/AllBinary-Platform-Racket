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

(define OrderHistoryRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.OrderHistoryRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (OrderHistoryRequestHelperFactory.jstatic_FACTORYNAME) (OrderHistoryRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (OrderHistoryRequestHelperFactory.jclassValue) OrderHistoryRequestHelperFactory%)
(JR.registerType "OrderHistoryRequestHelperFactory" OrderHistoryRequestHelperFactory%)

(define OrderHistoryRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (OrderHistoryRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? OrderHistoryRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! OrderHistoryRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderHistoryRequestHelper"))
  OrderHistoryRequestHelperFactory.jcell_CLASSNAME)
(define (OrderHistoryRequestHelperFactory.jsetstatic_CLASSNAME value) (set! OrderHistoryRequestHelperFactory.jcell_CLASSNAME value))

(define OrderHistoryRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (OrderHistoryRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? OrderHistoryRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! OrderHistoryRequestHelperFactory.jcell_FACTORYNAME "OrderHistoryRequestHelperFactory"))
  OrderHistoryRequestHelperFactory.jcell_FACTORYNAME)
(define (OrderHistoryRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! OrderHistoryRequestHelperFactory.jcell_FACTORYNAME value))

(define (OrderHistoryRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (OrderHistoryRequestHelperFactory.jnew_0)
  (define this (new OrderHistoryRequestHelperFactory% [jclass "OrderHistoryRequestHelperFactory"]))
  (OrderHistoryRequestHelperFactory.jinit_0 this)
  this)



