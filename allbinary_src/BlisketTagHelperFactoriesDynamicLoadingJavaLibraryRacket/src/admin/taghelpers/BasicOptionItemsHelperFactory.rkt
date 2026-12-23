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

(define BasicOptionItemsHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasicOptionItemsHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (BasicOptionItemsHelperFactory.jstatic_FACTORYNAME) (BasicOptionItemsHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (BasicOptionItemsHelperFactory.jclassValue) BasicOptionItemsHelperFactory%)
(JR.registerType "BasicOptionItemsHelperFactory" BasicOptionItemsHelperFactory%)

(define BasicOptionItemsHelperFactory.jcell_CLASSNAME 'jnone)
(define (BasicOptionItemsHelperFactory.jstatic_CLASSNAME)
  (when (eq? BasicOptionItemsHelperFactory.jcell_CLASSNAME 'jnone) (set! BasicOptionItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicOptionItemsHelper"))
  BasicOptionItemsHelperFactory.jcell_CLASSNAME)
(define (BasicOptionItemsHelperFactory.jsetstatic_CLASSNAME value) (set! BasicOptionItemsHelperFactory.jcell_CLASSNAME value))

(define BasicOptionItemsHelperFactory.jcell_FACTORYNAME 'jnone)
(define (BasicOptionItemsHelperFactory.jstatic_FACTORYNAME)
  (when (eq? BasicOptionItemsHelperFactory.jcell_FACTORYNAME 'jnone) (set! BasicOptionItemsHelperFactory.jcell_FACTORYNAME "BasicOptionItemsHelperFactory"))
  BasicOptionItemsHelperFactory.jcell_FACTORYNAME)
(define (BasicOptionItemsHelperFactory.jsetstatic_FACTORYNAME value) (set! BasicOptionItemsHelperFactory.jcell_FACTORYNAME value))

(define (BasicOptionItemsHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicOptionItemsHelperFactory.jnew_0)
  (define this (new BasicOptionItemsHelperFactory% [jclass "BasicOptionItemsHelperFactory"]))
  (BasicOptionItemsHelperFactory.jinit_0 this)
  this)



