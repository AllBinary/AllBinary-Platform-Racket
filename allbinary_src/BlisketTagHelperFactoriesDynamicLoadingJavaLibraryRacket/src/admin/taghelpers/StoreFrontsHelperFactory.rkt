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

(define StoreFrontsHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StoreFrontsHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (StoreFrontsHelperFactory.jstatic_FACTORYNAME) (StoreFrontsHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (StoreFrontsHelperFactory.jclassValue) StoreFrontsHelperFactory%)
(JR.registerType "StoreFrontsHelperFactory" StoreFrontsHelperFactory%)

(define StoreFrontsHelperFactory.jcell_CLASSNAME 'jnone)
(define (StoreFrontsHelperFactory.jstatic_CLASSNAME)
  (when (eq? StoreFrontsHelperFactory.jcell_CLASSNAME 'jnone) (set! StoreFrontsHelperFactory.jcell_CLASSNAME "admin.taghelpers.StoreFrontsHelper"))
  StoreFrontsHelperFactory.jcell_CLASSNAME)
(define (StoreFrontsHelperFactory.jsetstatic_CLASSNAME value) (set! StoreFrontsHelperFactory.jcell_CLASSNAME value))

(define StoreFrontsHelperFactory.jcell_FACTORYNAME 'jnone)
(define (StoreFrontsHelperFactory.jstatic_FACTORYNAME)
  (when (eq? StoreFrontsHelperFactory.jcell_FACTORYNAME 'jnone) (set! StoreFrontsHelperFactory.jcell_FACTORYNAME "StoreFrontsHelperFactory"))
  StoreFrontsHelperFactory.jcell_FACTORYNAME)
(define (StoreFrontsHelperFactory.jsetstatic_FACTORYNAME value) (set! StoreFrontsHelperFactory.jcell_FACTORYNAME value))

(define (StoreFrontsHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontsHelperFactory.jnew_0)
  (define this (new StoreFrontsHelperFactory% [jclass "StoreFrontsHelperFactory"]))
  (StoreFrontsHelperFactory.jinit_0 this)
  this)



