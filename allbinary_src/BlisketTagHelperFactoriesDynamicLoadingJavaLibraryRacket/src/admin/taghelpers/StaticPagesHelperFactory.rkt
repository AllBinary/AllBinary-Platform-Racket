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

(define StaticPagesHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StaticPagesHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (StaticPagesHelperFactory.jstatic_FACTORYNAME) (StaticPagesHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (StaticPagesHelperFactory.jclassValue) StaticPagesHelperFactory%)
(JR.registerType "StaticPagesHelperFactory" StaticPagesHelperFactory%)

(define StaticPagesHelperFactory.jcell_CLASSNAME 'jnone)
(define (StaticPagesHelperFactory.jstatic_CLASSNAME)
  (when (eq? StaticPagesHelperFactory.jcell_CLASSNAME 'jnone) (set! StaticPagesHelperFactory.jcell_CLASSNAME "admin.taghelpers.StaticPagesHelper"))
  StaticPagesHelperFactory.jcell_CLASSNAME)
(define (StaticPagesHelperFactory.jsetstatic_CLASSNAME value) (set! StaticPagesHelperFactory.jcell_CLASSNAME value))

(define StaticPagesHelperFactory.jcell_FACTORYNAME 'jnone)
(define (StaticPagesHelperFactory.jstatic_FACTORYNAME)
  (when (eq? StaticPagesHelperFactory.jcell_FACTORYNAME 'jnone) (set! StaticPagesHelperFactory.jcell_FACTORYNAME "StaticPagesHelperFactory"))
  StaticPagesHelperFactory.jcell_FACTORYNAME)
(define (StaticPagesHelperFactory.jsetstatic_FACTORYNAME value) (set! StaticPagesHelperFactory.jcell_FACTORYNAME value))

(define (StaticPagesHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (StaticPagesHelperFactory.jnew_0)
  (define this (new StaticPagesHelperFactory% [jclass "StaticPagesHelperFactory"]))
  (StaticPagesHelperFactory.jinit_0 this)
  this)



