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
;; package taghelpers

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/util/HashMap.rkt")
(lazy-require ["../admin/taghelpers/HelperFactory.rkt" (HelperFactory.jm_getInstance_4)])
(provide (all-defined-out))

(define InventoryHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.InventoryHelperFactory")))
(define (InventoryHelperFactory.jclassValue) InventoryHelperFactory%)
(JR.registerType "InventoryHelperFactory" InventoryHelperFactory%)

(define InventoryHelperFactory.jcell_CLASSNAME 'jnone)
(define (InventoryHelperFactory.jstatic_CLASSNAME)
  (when (eq? InventoryHelperFactory.jcell_CLASSNAME 'jnone) (set! InventoryHelperFactory.jcell_CLASSNAME "taghelpers.InventoryHelper"))
  InventoryHelperFactory.jcell_CLASSNAME)
(define (InventoryHelperFactory.jsetstatic_CLASSNAME value) (set! InventoryHelperFactory.jcell_CLASSNAME value))

(define InventoryHelperFactory.jcell_FACTORYNAME 'jnone)
(define (InventoryHelperFactory.jstatic_FACTORYNAME)
  (when (eq? InventoryHelperFactory.jcell_FACTORYNAME 'jnone) (set! InventoryHelperFactory.jcell_FACTORYNAME "taghelpers.InventoryHelperFactory"))
  InventoryHelperFactory.jcell_FACTORYNAME)
(define (InventoryHelperFactory.jsetstatic_FACTORYNAME value) (set! InventoryHelperFactory.jcell_FACTORYNAME value))

(define (InventoryHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InventoryHelperFactory.jnew_0)
  (define this (new InventoryHelperFactory% [jclass "InventoryHelperFactory"]))
  (InventoryHelperFactory.jinit_0 this)
  this)

(define (InventoryHelperFactory.jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (InventoryHelperFactory.jstatic_FACTORYNAME) (InventoryHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))



