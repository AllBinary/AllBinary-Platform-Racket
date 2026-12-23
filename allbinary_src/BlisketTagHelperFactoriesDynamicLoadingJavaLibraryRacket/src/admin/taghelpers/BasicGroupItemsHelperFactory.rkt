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

(define BasicGroupItemsHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasicGroupItemsHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (BasicGroupItemsHelperFactory.jstatic_FACTORYNAME) (BasicGroupItemsHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (BasicGroupItemsHelperFactory.jclassValue) BasicGroupItemsHelperFactory%)
(JR.registerType "BasicGroupItemsHelperFactory" BasicGroupItemsHelperFactory%)

(define BasicGroupItemsHelperFactory.jcell_CLASSNAME 'jnone)
(define (BasicGroupItemsHelperFactory.jstatic_CLASSNAME)
  (when (eq? BasicGroupItemsHelperFactory.jcell_CLASSNAME 'jnone) (set! BasicGroupItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicGroupItemsHelper"))
  BasicGroupItemsHelperFactory.jcell_CLASSNAME)
(define (BasicGroupItemsHelperFactory.jsetstatic_CLASSNAME value) (set! BasicGroupItemsHelperFactory.jcell_CLASSNAME value))

(define BasicGroupItemsHelperFactory.jcell_FACTORYNAME 'jnone)
(define (BasicGroupItemsHelperFactory.jstatic_FACTORYNAME)
  (when (eq? BasicGroupItemsHelperFactory.jcell_FACTORYNAME 'jnone) (set! BasicGroupItemsHelperFactory.jcell_FACTORYNAME "BasicGroupItemsHelperFactory"))
  BasicGroupItemsHelperFactory.jcell_FACTORYNAME)
(define (BasicGroupItemsHelperFactory.jsetstatic_FACTORYNAME value) (set! BasicGroupItemsHelperFactory.jcell_FACTORYNAME value))

(define (BasicGroupItemsHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicGroupItemsHelperFactory.jnew_0)
  (define this (new BasicGroupItemsHelperFactory% [jclass "BasicGroupItemsHelperFactory"]))
  (BasicGroupItemsHelperFactory.jinit_0 this)
  this)



