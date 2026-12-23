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

(define QuoteHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.QuoteHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (QuoteHelperFactory.jstatic_FACTORYNAME) (QuoteHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (QuoteHelperFactory.jclassValue) QuoteHelperFactory%)
(JR.registerType "QuoteHelperFactory" QuoteHelperFactory%)

(define QuoteHelperFactory.jcell_CLASSNAME 'jnone)
(define (QuoteHelperFactory.jstatic_CLASSNAME)
  (when (eq? QuoteHelperFactory.jcell_CLASSNAME 'jnone) (set! QuoteHelperFactory.jcell_CLASSNAME "admin.taghelpers.QuoteHelper"))
  QuoteHelperFactory.jcell_CLASSNAME)
(define (QuoteHelperFactory.jsetstatic_CLASSNAME value) (set! QuoteHelperFactory.jcell_CLASSNAME value))

(define QuoteHelperFactory.jcell_FACTORYNAME 'jnone)
(define (QuoteHelperFactory.jstatic_FACTORYNAME)
  (when (eq? QuoteHelperFactory.jcell_FACTORYNAME 'jnone) (set! QuoteHelperFactory.jcell_FACTORYNAME "QuoteHelperFactory"))
  QuoteHelperFactory.jcell_FACTORYNAME)
(define (QuoteHelperFactory.jsetstatic_FACTORYNAME value) (set! QuoteHelperFactory.jcell_FACTORYNAME value))

(define (QuoteHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (QuoteHelperFactory.jnew_0)
  (define this (new QuoteHelperFactory% [jclass "QuoteHelperFactory"]))
  (QuoteHelperFactory.jinit_0 this)
  this)



