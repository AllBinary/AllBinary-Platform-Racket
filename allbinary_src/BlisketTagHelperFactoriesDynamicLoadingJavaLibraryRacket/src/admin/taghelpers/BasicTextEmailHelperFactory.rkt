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

(define BasicTextEmailHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasicTextEmailHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (BasicTextEmailHelperFactory.jstatic_FACTORYNAME) (BasicTextEmailHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (BasicTextEmailHelperFactory.jclassValue) BasicTextEmailHelperFactory%)
(JR.registerType "BasicTextEmailHelperFactory" BasicTextEmailHelperFactory%)

(define BasicTextEmailHelperFactory.jcell_CLASSNAME 'jnone)
(define (BasicTextEmailHelperFactory.jstatic_CLASSNAME)
  (when (eq? BasicTextEmailHelperFactory.jcell_CLASSNAME 'jnone) (set! BasicTextEmailHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicTextEmailHelper"))
  BasicTextEmailHelperFactory.jcell_CLASSNAME)
(define (BasicTextEmailHelperFactory.jsetstatic_CLASSNAME value) (set! BasicTextEmailHelperFactory.jcell_CLASSNAME value))

(define BasicTextEmailHelperFactory.jcell_FACTORYNAME 'jnone)
(define (BasicTextEmailHelperFactory.jstatic_FACTORYNAME)
  (when (eq? BasicTextEmailHelperFactory.jcell_FACTORYNAME 'jnone) (set! BasicTextEmailHelperFactory.jcell_FACTORYNAME "BasicTextEmailHelperFactory"))
  BasicTextEmailHelperFactory.jcell_FACTORYNAME)
(define (BasicTextEmailHelperFactory.jsetstatic_FACTORYNAME value) (set! BasicTextEmailHelperFactory.jcell_FACTORYNAME value))

(define (BasicTextEmailHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicTextEmailHelperFactory.jnew_0)
  (define this (new BasicTextEmailHelperFactory% [jclass "BasicTextEmailHelperFactory"]))
  (BasicTextEmailHelperFactory.jinit_0 this)
  this)



