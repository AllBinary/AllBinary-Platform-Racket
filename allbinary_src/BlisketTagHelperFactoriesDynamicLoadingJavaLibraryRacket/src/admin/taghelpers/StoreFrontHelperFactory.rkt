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

(define StoreFrontHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StoreFrontHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (StoreFrontHelperFactory.jstatic_FACTORYNAME) (StoreFrontHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (StoreFrontHelperFactory.jclassValue) StoreFrontHelperFactory%)
(JR.registerType "StoreFrontHelperFactory" StoreFrontHelperFactory%)

(define StoreFrontHelperFactory.jcell_CLASSNAME 'jnone)
(define (StoreFrontHelperFactory.jstatic_CLASSNAME)
  (when (eq? StoreFrontHelperFactory.jcell_CLASSNAME 'jnone) (set! StoreFrontHelperFactory.jcell_CLASSNAME "admin.taghelpers.StoreFrontHelper"))
  StoreFrontHelperFactory.jcell_CLASSNAME)
(define (StoreFrontHelperFactory.jsetstatic_CLASSNAME value) (set! StoreFrontHelperFactory.jcell_CLASSNAME value))

(define StoreFrontHelperFactory.jcell_FACTORYNAME 'jnone)
(define (StoreFrontHelperFactory.jstatic_FACTORYNAME)
  (when (eq? StoreFrontHelperFactory.jcell_FACTORYNAME 'jnone) (set! StoreFrontHelperFactory.jcell_FACTORYNAME "StoreFrontHelperFactory"))
  StoreFrontHelperFactory.jcell_FACTORYNAME)
(define (StoreFrontHelperFactory.jsetstatic_FACTORYNAME value) (set! StoreFrontHelperFactory.jcell_FACTORYNAME value))

(define (StoreFrontHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontHelperFactory.jnew_0)
  (define this (new StoreFrontHelperFactory% [jclass "StoreFrontHelperFactory"]))
  (StoreFrontHelperFactory.jinit_0 this)
  this)



