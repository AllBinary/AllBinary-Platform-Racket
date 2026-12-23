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

(define StaticPagesRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StaticPagesRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (StaticPagesRequestHelperFactory.jstatic_FACTORYNAME) (StaticPagesRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (StaticPagesRequestHelperFactory.jclassValue) StaticPagesRequestHelperFactory%)
(JR.registerType "StaticPagesRequestHelperFactory" StaticPagesRequestHelperFactory%)

(define StaticPagesRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (StaticPagesRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? StaticPagesRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! StaticPagesRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.StaticPagesRequestHelper"))
  StaticPagesRequestHelperFactory.jcell_CLASSNAME)
(define (StaticPagesRequestHelperFactory.jsetstatic_CLASSNAME value) (set! StaticPagesRequestHelperFactory.jcell_CLASSNAME value))

(define StaticPagesRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (StaticPagesRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? StaticPagesRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! StaticPagesRequestHelperFactory.jcell_FACTORYNAME "StaticPagesRequestHelperFactory"))
  StaticPagesRequestHelperFactory.jcell_FACTORYNAME)
(define (StaticPagesRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! StaticPagesRequestHelperFactory.jcell_FACTORYNAME value))

(define (StaticPagesRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (StaticPagesRequestHelperFactory.jnew_0)
  (define this (new StaticPagesRequestHelperFactory% [jclass "StaticPagesRequestHelperFactory"]))
  (StaticPagesRequestHelperFactory.jinit_0 this)
  this)



