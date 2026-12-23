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

(define SpecialItemsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.SpecialItemsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (SpecialItemsRequestHelperFactory.jstatic_FACTORYNAME) (SpecialItemsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (SpecialItemsRequestHelperFactory.jclassValue) SpecialItemsRequestHelperFactory%)
(JR.registerType "SpecialItemsRequestHelperFactory" SpecialItemsRequestHelperFactory%)

(define SpecialItemsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (SpecialItemsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? SpecialItemsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! SpecialItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.SpecialItemsRequestHelper"))
  SpecialItemsRequestHelperFactory.jcell_CLASSNAME)
(define (SpecialItemsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! SpecialItemsRequestHelperFactory.jcell_CLASSNAME value))

(define SpecialItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (SpecialItemsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? SpecialItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! SpecialItemsRequestHelperFactory.jcell_FACTORYNAME "SpecialItemsRequestHelperFactory"))
  SpecialItemsRequestHelperFactory.jcell_FACTORYNAME)
(define (SpecialItemsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! SpecialItemsRequestHelperFactory.jcell_FACTORYNAME value))

(define (SpecialItemsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (SpecialItemsRequestHelperFactory.jnew_0)
  (define this (new SpecialItemsRequestHelperFactory% [jclass "SpecialItemsRequestHelperFactory"]))
  (SpecialItemsRequestHelperFactory.jinit_0 this)
  this)



