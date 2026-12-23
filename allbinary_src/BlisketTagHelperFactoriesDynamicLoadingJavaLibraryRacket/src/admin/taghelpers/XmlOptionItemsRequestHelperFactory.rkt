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

(define XmlOptionItemsRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.XmlOptionItemsRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (XmlOptionItemsRequestHelperFactory.jstatic_FACTORYNAME) (XmlOptionItemsRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (XmlOptionItemsRequestHelperFactory.jclassValue) XmlOptionItemsRequestHelperFactory%)
(JR.registerType "XmlOptionItemsRequestHelperFactory" XmlOptionItemsRequestHelperFactory%)

(define XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (XmlOptionItemsRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.XmlOptionItemsRequestHelper"))
  XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME)
(define (XmlOptionItemsRequestHelperFactory.jsetstatic_CLASSNAME value) (set! XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME value))

(define XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (XmlOptionItemsRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME "XmlOptionHelperFactory"))
  XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME)
(define (XmlOptionItemsRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME value))

(define (XmlOptionItemsRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (XmlOptionItemsRequestHelperFactory.jnew_0)
  (define this (new XmlOptionItemsRequestHelperFactory% [jclass "XmlOptionItemsRequestHelperFactory"]))
  (XmlOptionItemsRequestHelperFactory.jinit_0 this)
  this)



