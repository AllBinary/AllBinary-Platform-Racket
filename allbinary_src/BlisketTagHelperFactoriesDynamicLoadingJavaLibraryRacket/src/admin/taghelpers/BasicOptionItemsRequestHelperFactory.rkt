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

(define BasicOptionItemsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasicOptionItemsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (BasicOptionItemsRequestHelperFactory.jstatic_FACTORYNAME) (BasicOptionItemsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (BasicOptionItemsRequestHelperFactory.jclassValue) BasicOptionItemsRequestHelperFactory%)
(JR.registerType "BasicOptionItemsRequestHelperFactory" BasicOptionItemsRequestHelperFactory%)

(define BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (BasicOptionItemsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicOptionItemsRequestHelper"))
  BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME)
(define (BasicOptionItemsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME value))

(define BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (BasicOptionItemsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME "BasicOptionItemsRequestHelperFactory"))
  BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME)
(define (BasicOptionItemsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME value))

(define (BasicOptionItemsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicOptionItemsRequestHelperFactory.jnew_0)
  (define this (new BasicOptionItemsRequestHelperFactory% [jclass "BasicOptionItemsRequestHelperFactory"]))
  (BasicOptionItemsRequestHelperFactory.jinit_0 this)
  this)



