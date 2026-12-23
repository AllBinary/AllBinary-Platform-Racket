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

(define StoreFrontsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StoreFrontsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (StoreFrontsRequestHelperFactory.jstatic_FACTORYNAME) (StoreFrontsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (StoreFrontsRequestHelperFactory.jclassValue) StoreFrontsRequestHelperFactory%)
(JR.registerType "StoreFrontsRequestHelperFactory" StoreFrontsRequestHelperFactory%)

(define StoreFrontsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (StoreFrontsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? StoreFrontsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! StoreFrontsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.StoreFrontsRequestHelper"))
  StoreFrontsRequestHelperFactory.jcell_CLASSNAME)
(define (StoreFrontsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! StoreFrontsRequestHelperFactory.jcell_CLASSNAME value))

(define StoreFrontsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (StoreFrontsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? StoreFrontsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! StoreFrontsRequestHelperFactory.jcell_FACTORYNAME "StoreFrontsRequestHelperFactory"))
  StoreFrontsRequestHelperFactory.jcell_FACTORYNAME)
(define (StoreFrontsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! StoreFrontsRequestHelperFactory.jcell_FACTORYNAME value))

(define (StoreFrontsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontsRequestHelperFactory.jnew_0)
  (define this (new StoreFrontsRequestHelperFactory% [jclass "StoreFrontsRequestHelperFactory"]))
  (StoreFrontsRequestHelperFactory.jinit_0 this)
  this)



