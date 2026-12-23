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

(define WorkFlowHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.WorkFlowHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (WorkFlowHelperFactory.jstatic_FACTORYNAME) (WorkFlowHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (WorkFlowHelperFactory.jclassValue) WorkFlowHelperFactory%)
(JR.registerType "WorkFlowHelperFactory" WorkFlowHelperFactory%)

(define WorkFlowHelperFactory.jcell_CLASSNAME 'jnone)
(define (WorkFlowHelperFactory.jstatic_CLASSNAME)
  (when (eq? WorkFlowHelperFactory.jcell_CLASSNAME 'jnone) (set! WorkFlowHelperFactory.jcell_CLASSNAME "admin.taghelpers.WorkFlowHelper"))
  WorkFlowHelperFactory.jcell_CLASSNAME)
(define (WorkFlowHelperFactory.jsetstatic_CLASSNAME value) (set! WorkFlowHelperFactory.jcell_CLASSNAME value))

(define WorkFlowHelperFactory.jcell_FACTORYNAME 'jnone)
(define (WorkFlowHelperFactory.jstatic_FACTORYNAME)
  (when (eq? WorkFlowHelperFactory.jcell_FACTORYNAME 'jnone) (set! WorkFlowHelperFactory.jcell_FACTORYNAME "WorkFlowHelperFactory"))
  WorkFlowHelperFactory.jcell_FACTORYNAME)
(define (WorkFlowHelperFactory.jsetstatic_FACTORYNAME value) (set! WorkFlowHelperFactory.jcell_FACTORYNAME value))

(define (WorkFlowHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (WorkFlowHelperFactory.jnew_0)
  (define this (new WorkFlowHelperFactory% [jclass "WorkFlowHelperFactory"]))
  (WorkFlowHelperFactory.jinit_0 this)
  this)



