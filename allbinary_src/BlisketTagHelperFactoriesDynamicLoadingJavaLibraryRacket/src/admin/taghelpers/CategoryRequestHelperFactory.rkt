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

(define CategoryRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.CategoryRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (CategoryRequestHelperFactory.jstatic_FACTORYNAME) (CategoryRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (CategoryRequestHelperFactory.jclassValue) CategoryRequestHelperFactory%)
(JR.registerType "CategoryRequestHelperFactory" CategoryRequestHelperFactory%)

(define CategoryRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (CategoryRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? CategoryRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! CategoryRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.CategoryRequestHelper"))
  CategoryRequestHelperFactory.jcell_CLASSNAME)
(define (CategoryRequestHelperFactory.jsetstatic_CLASSNAME value) (set! CategoryRequestHelperFactory.jcell_CLASSNAME value))

(define CategoryRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (CategoryRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? CategoryRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! CategoryRequestHelperFactory.jcell_FACTORYNAME "CategoryRequestHelperFactory"))
  CategoryRequestHelperFactory.jcell_FACTORYNAME)
(define (CategoryRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! CategoryRequestHelperFactory.jcell_FACTORYNAME value))

(define (CategoryRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CategoryRequestHelperFactory.jnew_0)
  (define this (new CategoryRequestHelperFactory% [jclass "CategoryRequestHelperFactory"]))
  (CategoryRequestHelperFactory.jinit_0 this)
  this)



