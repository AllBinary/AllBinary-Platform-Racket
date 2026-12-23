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

(define InventoryRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.InventoryRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (InventoryRequestHelperFactory.jstatic_FACTORYNAME) (InventoryRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (InventoryRequestHelperFactory.jclassValue) InventoryRequestHelperFactory%)
(JR.registerType "InventoryRequestHelperFactory" InventoryRequestHelperFactory%)

(define InventoryRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (InventoryRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? InventoryRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! InventoryRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.InventoryRequestHelper"))
  InventoryRequestHelperFactory.jcell_CLASSNAME)
(define (InventoryRequestHelperFactory.jsetstatic_CLASSNAME value) (set! InventoryRequestHelperFactory.jcell_CLASSNAME value))

(define InventoryRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (InventoryRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? InventoryRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! InventoryRequestHelperFactory.jcell_FACTORYNAME "InventoryRequestHelperFactory"))
  InventoryRequestHelperFactory.jcell_FACTORYNAME)
(define (InventoryRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! InventoryRequestHelperFactory.jcell_FACTORYNAME value))

(define (InventoryRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InventoryRequestHelperFactory.jnew_0)
  (define this (new InventoryRequestHelperFactory% [jclass "InventoryRequestHelperFactory"]))
  (InventoryRequestHelperFactory.jinit_0 this)
  this)



