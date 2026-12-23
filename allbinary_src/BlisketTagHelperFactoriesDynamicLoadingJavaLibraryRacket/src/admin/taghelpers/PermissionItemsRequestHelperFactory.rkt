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

(define PermissionItemsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PermissionItemsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (PermissionItemsRequestHelperFactory.jstatic_FACTORYNAME) (PermissionItemsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (PermissionItemsRequestHelperFactory.jclassValue) PermissionItemsRequestHelperFactory%)
(JR.registerType "PermissionItemsRequestHelperFactory" PermissionItemsRequestHelperFactory%)

(define PermissionItemsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (PermissionItemsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? PermissionItemsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! PermissionItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.PermissionItemsRequestHelper"))
  PermissionItemsRequestHelperFactory.jcell_CLASSNAME)
(define (PermissionItemsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! PermissionItemsRequestHelperFactory.jcell_CLASSNAME value))

(define PermissionItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (PermissionItemsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? PermissionItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! PermissionItemsRequestHelperFactory.jcell_FACTORYNAME "PermissionItemsRequestHelperFactory"))
  PermissionItemsRequestHelperFactory.jcell_FACTORYNAME)
(define (PermissionItemsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! PermissionItemsRequestHelperFactory.jcell_FACTORYNAME value))

(define (PermissionItemsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PermissionItemsRequestHelperFactory.jnew_0)
  (define this (new PermissionItemsRequestHelperFactory% [jclass "PermissionItemsRequestHelperFactory"]))
  (PermissionItemsRequestHelperFactory.jinit_0 this)
  this)



