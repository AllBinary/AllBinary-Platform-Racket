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

(define UpdateOrderHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.UpdateOrderHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (UpdateOrderHelperFactory.jstatic_FACTORYNAME) (UpdateOrderHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (UpdateOrderHelperFactory.jclassValue) UpdateOrderHelperFactory%)
(JR.registerType "UpdateOrderHelperFactory" UpdateOrderHelperFactory%)

(define UpdateOrderHelperFactory.jcell_CLASSNAME 'jnone)
(define (UpdateOrderHelperFactory.jstatic_CLASSNAME)
  (when (eq? UpdateOrderHelperFactory.jcell_CLASSNAME 'jnone) (set! UpdateOrderHelperFactory.jcell_CLASSNAME "admin.taghelpers.UpdateOrderHelper"))
  UpdateOrderHelperFactory.jcell_CLASSNAME)
(define (UpdateOrderHelperFactory.jsetstatic_CLASSNAME value) (set! UpdateOrderHelperFactory.jcell_CLASSNAME value))

(define UpdateOrderHelperFactory.jcell_FACTORYNAME 'jnone)
(define (UpdateOrderHelperFactory.jstatic_FACTORYNAME)
  (when (eq? UpdateOrderHelperFactory.jcell_FACTORYNAME 'jnone) (set! UpdateOrderHelperFactory.jcell_FACTORYNAME "UpdateOrderHelperFactory"))
  UpdateOrderHelperFactory.jcell_FACTORYNAME)
(define (UpdateOrderHelperFactory.jsetstatic_FACTORYNAME value) (set! UpdateOrderHelperFactory.jcell_FACTORYNAME value))

(define (UpdateOrderHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UpdateOrderHelperFactory.jnew_0)
  (define this (new UpdateOrderHelperFactory% [jclass "UpdateOrderHelperFactory"]))
  (UpdateOrderHelperFactory.jinit_0 this)
  this)



