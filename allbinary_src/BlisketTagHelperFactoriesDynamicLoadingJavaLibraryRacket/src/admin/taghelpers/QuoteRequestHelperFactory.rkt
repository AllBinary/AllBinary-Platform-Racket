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

(define QuoteRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.QuoteRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (QuoteRequestHelperFactory.jstatic_FACTORYNAME) (QuoteRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (QuoteRequestHelperFactory.jclassValue) QuoteRequestHelperFactory%)
(JR.registerType "QuoteRequestHelperFactory" QuoteRequestHelperFactory%)

(define QuoteRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (QuoteRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? QuoteRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! QuoteRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.QuoteRequestHelper"))
  QuoteRequestHelperFactory.jcell_CLASSNAME)
(define (QuoteRequestHelperFactory.jsetstatic_CLASSNAME value) (set! QuoteRequestHelperFactory.jcell_CLASSNAME value))

(define QuoteRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (QuoteRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? QuoteRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! QuoteRequestHelperFactory.jcell_FACTORYNAME "QuodeRequestHelperFactory"))
  QuoteRequestHelperFactory.jcell_FACTORYNAME)
(define (QuoteRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! QuoteRequestHelperFactory.jcell_FACTORYNAME value))

(define (QuoteRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (QuoteRequestHelperFactory.jnew_0)
  (define this (new QuoteRequestHelperFactory% [jclass "QuoteRequestHelperFactory"]))
  (QuoteRequestHelperFactory.jinit_0 this)
  this)



