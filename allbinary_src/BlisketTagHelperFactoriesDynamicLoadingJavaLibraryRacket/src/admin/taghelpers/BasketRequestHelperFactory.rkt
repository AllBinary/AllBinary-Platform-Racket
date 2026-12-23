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

(define BasketRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasketRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (BasketRequestHelperFactory.jstatic_FACTORYNAME) (BasketRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (BasketRequestHelperFactory.jclassValue) BasketRequestHelperFactory%)
(JR.registerType "BasketRequestHelperFactory" BasketRequestHelperFactory%)

(define BasketRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (BasketRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? BasketRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! BasketRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasketRequestHelper"))
  BasketRequestHelperFactory.jcell_CLASSNAME)
(define (BasketRequestHelperFactory.jsetstatic_CLASSNAME value) (set! BasketRequestHelperFactory.jcell_CLASSNAME value))

(define BasketRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (BasketRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? BasketRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! BasketRequestHelperFactory.jcell_FACTORYNAME "BasketRequestHelperFactory"))
  BasketRequestHelperFactory.jcell_FACTORYNAME)
(define (BasketRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! BasketRequestHelperFactory.jcell_FACTORYNAME value))

(define (BasketRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasketRequestHelperFactory.jnew_0)
  (define this (new BasketRequestHelperFactory% [jclass "BasketRequestHelperFactory"]))
  (BasketRequestHelperFactory.jinit_0 this)
  this)



