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

(define PermissionItemsHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PermissionItemsHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (PermissionItemsHelperFactory.jstatic_FACTORYNAME) (PermissionItemsHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (PermissionItemsHelperFactory.jclassValue) PermissionItemsHelperFactory%)
(JR.registerType "PermissionItemsHelperFactory" PermissionItemsHelperFactory%)

(define PermissionItemsHelperFactory.jcell_CLASSNAME 'jnone)
(define (PermissionItemsHelperFactory.jstatic_CLASSNAME)
  (when (eq? PermissionItemsHelperFactory.jcell_CLASSNAME 'jnone) (set! PermissionItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.PermissionItemsHelper"))
  PermissionItemsHelperFactory.jcell_CLASSNAME)
(define (PermissionItemsHelperFactory.jsetstatic_CLASSNAME value) (set! PermissionItemsHelperFactory.jcell_CLASSNAME value))

(define PermissionItemsHelperFactory.jcell_FACTORYNAME 'jnone)
(define (PermissionItemsHelperFactory.jstatic_FACTORYNAME)
  (when (eq? PermissionItemsHelperFactory.jcell_FACTORYNAME 'jnone) (set! PermissionItemsHelperFactory.jcell_FACTORYNAME "PermissionItemsHelperFactory"))
  PermissionItemsHelperFactory.jcell_FACTORYNAME)
(define (PermissionItemsHelperFactory.jsetstatic_FACTORYNAME value) (set! PermissionItemsHelperFactory.jcell_FACTORYNAME value))

(define (PermissionItemsHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PermissionItemsHelperFactory.jnew_0)
  (define this (new PermissionItemsHelperFactory% [jclass "PermissionItemsHelperFactory"]))
  (PermissionItemsHelperFactory.jinit_0 this)
  this)



