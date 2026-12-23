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
;; package taghelpers

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/util/HashMap.rkt"
  "../admin/taghelpers/TagHelperFactoryInterface.rkt")
(lazy-require ["../admin/taghelpers/HelperFactory.rkt" (HelperFactory.jm_getInstance_4)])
(provide (all-defined-out))
(provide (all-from-out "../admin/taghelpers/TagHelperFactoryInterface.rkt"))

(define ValidatedViewHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.ValidatedViewHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (ValidatedViewHelperFactory.jstatic_FACTORYNAME) (ValidatedViewHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (ValidatedViewHelperFactory.jclassValue) ValidatedViewHelperFactory%)
(JR.registerType "ValidatedViewHelperFactory" ValidatedViewHelperFactory%)

(define ValidatedViewHelperFactory.jcell_CLASSNAME 'jnone)
(define (ValidatedViewHelperFactory.jstatic_CLASSNAME)
  (when (eq? ValidatedViewHelperFactory.jcell_CLASSNAME 'jnone) (set! ValidatedViewHelperFactory.jcell_CLASSNAME "taghelpers.ValidationViewHelper"))
  ValidatedViewHelperFactory.jcell_CLASSNAME)
(define (ValidatedViewHelperFactory.jsetstatic_CLASSNAME value) (set! ValidatedViewHelperFactory.jcell_CLASSNAME value))

(define ValidatedViewHelperFactory.jcell_FACTORYNAME 'jnone)
(define (ValidatedViewHelperFactory.jstatic_FACTORYNAME)
  (when (eq? ValidatedViewHelperFactory.jcell_FACTORYNAME 'jnone) (set! ValidatedViewHelperFactory.jcell_FACTORYNAME "taghelpers.ValidationViewHelperFactory"))
  ValidatedViewHelperFactory.jcell_FACTORYNAME)
(define (ValidatedViewHelperFactory.jsetstatic_FACTORYNAME value) (set! ValidatedViewHelperFactory.jcell_FACTORYNAME value))

(define (ValidatedViewHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ValidatedViewHelperFactory.jnew_0)
  (define this (new ValidatedViewHelperFactory% [jclass "ValidatedViewHelperFactory"]))
  (ValidatedViewHelperFactory.jinit_0 this)
  this)



