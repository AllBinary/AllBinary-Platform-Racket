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

(define InitHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.InitHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (InitHelperFactory.jstatic_FACTORYNAME) (InitHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (InitHelperFactory.jclassValue) InitHelperFactory%)
(JR.registerType "InitHelperFactory" InitHelperFactory%)

(define InitHelperFactory.jcell_CLASSNAME 'jnone)
(define (InitHelperFactory.jstatic_CLASSNAME)
  (when (eq? InitHelperFactory.jcell_CLASSNAME 'jnone) (set! InitHelperFactory.jcell_CLASSNAME "admin.taghelpers.InitHelper"))
  InitHelperFactory.jcell_CLASSNAME)
(define (InitHelperFactory.jsetstatic_CLASSNAME value) (set! InitHelperFactory.jcell_CLASSNAME value))

(define InitHelperFactory.jcell_FACTORYNAME 'jnone)
(define (InitHelperFactory.jstatic_FACTORYNAME)
  (when (eq? InitHelperFactory.jcell_FACTORYNAME 'jnone) (set! InitHelperFactory.jcell_FACTORYNAME "InitHelperFactory"))
  InitHelperFactory.jcell_FACTORYNAME)
(define (InitHelperFactory.jsetstatic_FACTORYNAME value) (set! InitHelperFactory.jcell_FACTORYNAME value))

(define (InitHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InitHelperFactory.jnew_0)
  (define this (new InitHelperFactory% [jclass "InitHelperFactory"]))
  (InitHelperFactory.jinit_0 this)
  this)



