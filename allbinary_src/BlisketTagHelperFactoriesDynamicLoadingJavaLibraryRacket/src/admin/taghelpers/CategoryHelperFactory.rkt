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

(define CategoryHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.CategoryHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (CategoryHelperFactory.jstatic_FACTORYNAME) (CategoryHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (CategoryHelperFactory.jclassValue) CategoryHelperFactory%)
(JR.registerType "CategoryHelperFactory" CategoryHelperFactory%)

(define CategoryHelperFactory.jcell_CLASSNAME 'jnone)
(define (CategoryHelperFactory.jstatic_CLASSNAME)
  (when (eq? CategoryHelperFactory.jcell_CLASSNAME 'jnone) (set! CategoryHelperFactory.jcell_CLASSNAME "admin.taghelpers.CategoryHelper"))
  CategoryHelperFactory.jcell_CLASSNAME)
(define (CategoryHelperFactory.jsetstatic_CLASSNAME value) (set! CategoryHelperFactory.jcell_CLASSNAME value))

(define CategoryHelperFactory.jcell_FACTORYNAME 'jnone)
(define (CategoryHelperFactory.jstatic_FACTORYNAME)
  (when (eq? CategoryHelperFactory.jcell_FACTORYNAME 'jnone) (set! CategoryHelperFactory.jcell_FACTORYNAME "CategoryHelperFactory"))
  CategoryHelperFactory.jcell_FACTORYNAME)
(define (CategoryHelperFactory.jsetstatic_FACTORYNAME value) (set! CategoryHelperFactory.jcell_FACTORYNAME value))

(define (CategoryHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CategoryHelperFactory.jnew_0)
  (define this (new CategoryHelperFactory% [jclass "CategoryHelperFactory"]))
  (CategoryHelperFactory.jinit_0 this)
  this)



