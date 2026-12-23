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

(define AdminConfigurationRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.AdminConfigurationRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (AdminConfigurationRequestHelperFactory.jstatic_FACTORYNAME) (AdminConfigurationRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (AdminConfigurationRequestHelperFactory.jclassValue) AdminConfigurationRequestHelperFactory%)
(JR.registerType "AdminConfigurationRequestHelperFactory" AdminConfigurationRequestHelperFactory%)

(define AdminConfigurationRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (AdminConfigurationRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? AdminConfigurationRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! AdminConfigurationRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.AdminConfigurationRequestHelper"))
  AdminConfigurationRequestHelperFactory.jcell_CLASSNAME)
(define (AdminConfigurationRequestHelperFactory.jsetstatic_CLASSNAME value) (set! AdminConfigurationRequestHelperFactory.jcell_CLASSNAME value))

(define AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (AdminConfigurationRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME "AdminConfigurationRequestHelperFactory"))
  AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME)
(define (AdminConfigurationRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME value))

(define (AdminConfigurationRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AdminConfigurationRequestHelperFactory.jnew_0)
  (define this (new AdminConfigurationRequestHelperFactory% [jclass "AdminConfigurationRequestHelperFactory"]))
  (AdminConfigurationRequestHelperFactory.jinit_0 this)
  this)



