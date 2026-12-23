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

(define OrderHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.OrderHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (OrderHelperFactory.jstatic_FACTORYNAME) (OrderHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (OrderHelperFactory.jclassValue) OrderHelperFactory%)
(JR.registerType "OrderHelperFactory" OrderHelperFactory%)

(define OrderHelperFactory.jcell_CLASSNAME 'jnone)
(define (OrderHelperFactory.jstatic_CLASSNAME)
  (when (eq? OrderHelperFactory.jcell_CLASSNAME 'jnone) (set! OrderHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderHelper"))
  OrderHelperFactory.jcell_CLASSNAME)
(define (OrderHelperFactory.jsetstatic_CLASSNAME value) (set! OrderHelperFactory.jcell_CLASSNAME value))

(define OrderHelperFactory.jcell_FACTORYNAME 'jnone)
(define (OrderHelperFactory.jstatic_FACTORYNAME)
  (when (eq? OrderHelperFactory.jcell_FACTORYNAME 'jnone) (set! OrderHelperFactory.jcell_FACTORYNAME "OrderHelperFactory"))
  OrderHelperFactory.jcell_FACTORYNAME)
(define (OrderHelperFactory.jsetstatic_FACTORYNAME value) (set! OrderHelperFactory.jcell_FACTORYNAME value))

(define (OrderHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (OrderHelperFactory.jnew_0)
  (define this (new OrderHelperFactory% [jclass "OrderHelperFactory"]))
  (OrderHelperFactory.jinit_0 this)
  this)



