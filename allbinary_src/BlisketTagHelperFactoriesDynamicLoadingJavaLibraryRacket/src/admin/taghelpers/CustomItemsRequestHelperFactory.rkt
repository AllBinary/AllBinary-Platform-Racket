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

(define CustomItemsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.CustomItemsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (CustomItemsRequestHelperFactory.jstatic_FACTORYNAME) (CustomItemsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (CustomItemsRequestHelperFactory.jclassValue) CustomItemsRequestHelperFactory%)
(JR.registerType "CustomItemsRequestHelperFactory" CustomItemsRequestHelperFactory%)

(define CustomItemsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (CustomItemsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? CustomItemsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! CustomItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.CustomItemsRequestHelper"))
  CustomItemsRequestHelperFactory.jcell_CLASSNAME)
(define (CustomItemsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! CustomItemsRequestHelperFactory.jcell_CLASSNAME value))

(define CustomItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (CustomItemsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? CustomItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! CustomItemsRequestHelperFactory.jcell_FACTORYNAME "CustomItemsRequestHelperFactory"))
  CustomItemsRequestHelperFactory.jcell_FACTORYNAME)
(define (CustomItemsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! CustomItemsRequestHelperFactory.jcell_FACTORYNAME value))

(define (CustomItemsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CustomItemsRequestHelperFactory.jnew_0)
  (define this (new CustomItemsRequestHelperFactory% [jclass "CustomItemsRequestHelperFactory"]))
  (CustomItemsRequestHelperFactory.jinit_0 this)
  this)



