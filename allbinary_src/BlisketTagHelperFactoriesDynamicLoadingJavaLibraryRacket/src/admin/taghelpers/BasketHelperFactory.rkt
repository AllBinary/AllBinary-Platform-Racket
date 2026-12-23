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

(define BasketHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasketHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (BasketHelperFactory.jstatic_FACTORYNAME) (BasketHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (BasketHelperFactory.jclassValue) BasketHelperFactory%)
(JR.registerType "BasketHelperFactory" BasketHelperFactory%)

(define BasketHelperFactory.jcell_CLASSNAME 'jnone)
(define (BasketHelperFactory.jstatic_CLASSNAME)
  (when (eq? BasketHelperFactory.jcell_CLASSNAME 'jnone) (set! BasketHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasketHelper"))
  BasketHelperFactory.jcell_CLASSNAME)
(define (BasketHelperFactory.jsetstatic_CLASSNAME value) (set! BasketHelperFactory.jcell_CLASSNAME value))

(define BasketHelperFactory.jcell_FACTORYNAME 'jnone)
(define (BasketHelperFactory.jstatic_FACTORYNAME)
  (when (eq? BasketHelperFactory.jcell_FACTORYNAME 'jnone) (set! BasketHelperFactory.jcell_FACTORYNAME "BasketHelperFactory"))
  BasketHelperFactory.jcell_FACTORYNAME)
(define (BasketHelperFactory.jsetstatic_FACTORYNAME value) (set! BasketHelperFactory.jcell_FACTORYNAME value))

(define (BasketHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasketHelperFactory.jnew_0)
  (define this (new BasketHelperFactory% [jclass "BasketHelperFactory"]))
  (BasketHelperFactory.jinit_0 this)
  this)



