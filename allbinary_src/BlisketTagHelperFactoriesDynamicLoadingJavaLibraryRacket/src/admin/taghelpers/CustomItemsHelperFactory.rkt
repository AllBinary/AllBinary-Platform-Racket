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

(define CustomItemsHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.CustomItemsHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (CustomItemsHelperFactory.jstatic_FACTORYNAME) (CustomItemsHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (CustomItemsHelperFactory.jclassValue) CustomItemsHelperFactory%)
(JR.registerType "CustomItemsHelperFactory" CustomItemsHelperFactory%)

(define CustomItemsHelperFactory.jcell_CLASSNAME 'jnone)
(define (CustomItemsHelperFactory.jstatic_CLASSNAME)
  (when (eq? CustomItemsHelperFactory.jcell_CLASSNAME 'jnone) (set! CustomItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.CustomItemsHelper"))
  CustomItemsHelperFactory.jcell_CLASSNAME)
(define (CustomItemsHelperFactory.jsetstatic_CLASSNAME value) (set! CustomItemsHelperFactory.jcell_CLASSNAME value))

(define CustomItemsHelperFactory.jcell_FACTORYNAME 'jnone)
(define (CustomItemsHelperFactory.jstatic_FACTORYNAME)
  (when (eq? CustomItemsHelperFactory.jcell_FACTORYNAME 'jnone) (set! CustomItemsHelperFactory.jcell_FACTORYNAME "CustomItemselperFactory"))
  CustomItemsHelperFactory.jcell_FACTORYNAME)
(define (CustomItemsHelperFactory.jsetstatic_FACTORYNAME value) (set! CustomItemsHelperFactory.jcell_FACTORYNAME value))

(define (CustomItemsHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CustomItemsHelperFactory.jnew_0)
  (define this (new CustomItemsHelperFactory% [jclass "CustomItemsHelperFactory"]))
  (CustomItemsHelperFactory.jinit_0 this)
  this)



