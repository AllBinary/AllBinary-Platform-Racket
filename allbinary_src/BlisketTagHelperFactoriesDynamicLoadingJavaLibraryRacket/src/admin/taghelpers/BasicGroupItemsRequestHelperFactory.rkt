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

(define BasicGroupItemsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasicGroupItemsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (BasicGroupItemsRequestHelperFactory.jstatic_FACTORYNAME) (BasicGroupItemsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (BasicGroupItemsRequestHelperFactory.jclassValue) BasicGroupItemsRequestHelperFactory%)
(JR.registerType "BasicGroupItemsRequestHelperFactory" BasicGroupItemsRequestHelperFactory%)

(define BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (BasicGroupItemsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicGroupItemsRequestHelper"))
  BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME)
(define (BasicGroupItemsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME value))

(define BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (BasicGroupItemsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME "BasicGroupItemsRequestHelperFactory"))
  BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME)
(define (BasicGroupItemsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME value))

(define (BasicGroupItemsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicGroupItemsRequestHelperFactory.jnew_0)
  (define this (new BasicGroupItemsRequestHelperFactory% [jclass "BasicGroupItemsRequestHelperFactory"]))
  (BasicGroupItemsRequestHelperFactory.jinit_0 this)
  this)



