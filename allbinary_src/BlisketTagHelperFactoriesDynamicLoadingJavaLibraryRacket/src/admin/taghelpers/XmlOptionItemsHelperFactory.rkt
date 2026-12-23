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

(define XmlOptionItemsHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.XmlOptionItemsHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (XmlOptionItemsHelperFactory.jstatic_FACTORYNAME) (XmlOptionItemsHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (XmlOptionItemsHelperFactory.jclassValue) XmlOptionItemsHelperFactory%)
(JR.registerType "XmlOptionItemsHelperFactory" XmlOptionItemsHelperFactory%)

(define XmlOptionItemsHelperFactory.jcell_CLASSNAME 'jnone)
(define (XmlOptionItemsHelperFactory.jstatic_CLASSNAME)
  (when (eq? XmlOptionItemsHelperFactory.jcell_CLASSNAME 'jnone) (set! XmlOptionItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.XmlOptionItemsHelper"))
  XmlOptionItemsHelperFactory.jcell_CLASSNAME)
(define (XmlOptionItemsHelperFactory.jsetstatic_CLASSNAME value) (set! XmlOptionItemsHelperFactory.jcell_CLASSNAME value))

(define XmlOptionItemsHelperFactory.jcell_FACTORYNAME 'jnone)
(define (XmlOptionItemsHelperFactory.jstatic_FACTORYNAME)
  (when (eq? XmlOptionItemsHelperFactory.jcell_FACTORYNAME 'jnone) (set! XmlOptionItemsHelperFactory.jcell_FACTORYNAME "XmlOptionHelperFactory"))
  XmlOptionItemsHelperFactory.jcell_FACTORYNAME)
(define (XmlOptionItemsHelperFactory.jsetstatic_FACTORYNAME value) (set! XmlOptionItemsHelperFactory.jcell_FACTORYNAME value))

(define (XmlOptionItemsHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (XmlOptionItemsHelperFactory.jnew_0)
  (define this (new XmlOptionItemsHelperFactory% [jclass "XmlOptionItemsHelperFactory"]))
  (XmlOptionItemsHelperFactory.jinit_0 this)
  this)



