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

(define StoreTagWorkFlowHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.StoreTagWorkFlowHelperFactory")
    (define/public (jm_getInstance_2 _propertiesHashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (StoreTagWorkFlowHelperFactory.jstatic_FACTORYNAME) (StoreTagWorkFlowHelperFactory.jstatic_CLASSNAME) _propertiesHashMap _pageContext)))))))
(define (StoreTagWorkFlowHelperFactory.jclassValue) StoreTagWorkFlowHelperFactory%)
(JR.registerType "StoreTagWorkFlowHelperFactory" StoreTagWorkFlowHelperFactory%)

(define StoreTagWorkFlowHelperFactory.jcell_CLASSNAME 'jnone)
(define (StoreTagWorkFlowHelperFactory.jstatic_CLASSNAME)
  (when (eq? StoreTagWorkFlowHelperFactory.jcell_CLASSNAME 'jnone) (set! StoreTagWorkFlowHelperFactory.jcell_CLASSNAME "taghelpers.StoreTagWorkFlowHelper"))
  StoreTagWorkFlowHelperFactory.jcell_CLASSNAME)
(define (StoreTagWorkFlowHelperFactory.jsetstatic_CLASSNAME value) (set! StoreTagWorkFlowHelperFactory.jcell_CLASSNAME value))

(define StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME 'jnone)
(define (StoreTagWorkFlowHelperFactory.jstatic_FACTORYNAME)
  (when (eq? StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME 'jnone) (set! StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME "taghelpers.StoreTagWorkFlowHelperFactory"))
  StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME)
(define (StoreTagWorkFlowHelperFactory.jsetstatic_FACTORYNAME value) (set! StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME value))

(define (StoreTagWorkFlowHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (StoreTagWorkFlowHelperFactory.jnew_0)
  (define this (new StoreTagWorkFlowHelperFactory% [jclass "StoreTagWorkFlowHelperFactory"]))
  (StoreTagWorkFlowHelperFactory.jinit_0 this)
  this)



