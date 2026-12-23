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

(define AdminConfigurationHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.AdminConfigurationHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (AdminConfigurationHelperFactory.jstatic_FACTORYNAME) (AdminConfigurationHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (AdminConfigurationHelperFactory.jclassValue) AdminConfigurationHelperFactory%)
(JR.registerType "AdminConfigurationHelperFactory" AdminConfigurationHelperFactory%)

(define AdminConfigurationHelperFactory.jcell_CLASSNAME 'jnone)
(define (AdminConfigurationHelperFactory.jstatic_CLASSNAME)
  (when (eq? AdminConfigurationHelperFactory.jcell_CLASSNAME 'jnone) (set! AdminConfigurationHelperFactory.jcell_CLASSNAME "admin.taghelpers.AdminConfigurationHelper"))
  AdminConfigurationHelperFactory.jcell_CLASSNAME)
(define (AdminConfigurationHelperFactory.jsetstatic_CLASSNAME value) (set! AdminConfigurationHelperFactory.jcell_CLASSNAME value))

(define AdminConfigurationHelperFactory.jcell_FACTORYNAME 'jnone)
(define (AdminConfigurationHelperFactory.jstatic_FACTORYNAME)
  (when (eq? AdminConfigurationHelperFactory.jcell_FACTORYNAME 'jnone) (set! AdminConfigurationHelperFactory.jcell_FACTORYNAME "AdminConfigurationHelperFactory"))
  AdminConfigurationHelperFactory.jcell_FACTORYNAME)
(define (AdminConfigurationHelperFactory.jsetstatic_FACTORYNAME value) (set! AdminConfigurationHelperFactory.jcell_FACTORYNAME value))

(define (AdminConfigurationHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AdminConfigurationHelperFactory.jnew_0)
  (define this (new AdminConfigurationHelperFactory% [jclass "AdminConfigurationHelperFactory"]))
  (AdminConfigurationHelperFactory.jinit_0 this)
  this)



