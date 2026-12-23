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

(define OrderHistoryHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.OrderHistoryHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (OrderHistoryHelperFactory.jstatic_FACTORYNAME) (OrderHistoryHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (OrderHistoryHelperFactory.jclassValue) OrderHistoryHelperFactory%)
(JR.registerType "OrderHistoryHelperFactory" OrderHistoryHelperFactory%)

(define OrderHistoryHelperFactory.jcell_CLASSNAME 'jnone)
(define (OrderHistoryHelperFactory.jstatic_CLASSNAME)
  (when (eq? OrderHistoryHelperFactory.jcell_CLASSNAME 'jnone) (set! OrderHistoryHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderHistoryHelper"))
  OrderHistoryHelperFactory.jcell_CLASSNAME)
(define (OrderHistoryHelperFactory.jsetstatic_CLASSNAME value) (set! OrderHistoryHelperFactory.jcell_CLASSNAME value))

(define OrderHistoryHelperFactory.jcell_FACTORYNAME 'jnone)
(define (OrderHistoryHelperFactory.jstatic_FACTORYNAME)
  (when (eq? OrderHistoryHelperFactory.jcell_FACTORYNAME 'jnone) (set! OrderHistoryHelperFactory.jcell_FACTORYNAME "OrderHistoryHelperFactory"))
  OrderHistoryHelperFactory.jcell_FACTORYNAME)
(define (OrderHistoryHelperFactory.jsetstatic_FACTORYNAME value) (set! OrderHistoryHelperFactory.jcell_FACTORYNAME value))

(define (OrderHistoryHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (OrderHistoryHelperFactory.jnew_0)
  (define this (new OrderHistoryHelperFactory% [jclass "OrderHistoryHelperFactory"]))
  (OrderHistoryHelperFactory.jinit_0 this)
  this)



