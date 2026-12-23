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

(define WorkFlowRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.WorkFlowRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (WorkFlowRequestHelperFactory.jstatic_FACTORYNAME) (WorkFlowRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (WorkFlowRequestHelperFactory.jclassValue) WorkFlowRequestHelperFactory%)
(JR.registerType "WorkFlowRequestHelperFactory" WorkFlowRequestHelperFactory%)

(define WorkFlowRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (WorkFlowRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? WorkFlowRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! WorkFlowRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.WorkFlowHelper"))
  WorkFlowRequestHelperFactory.jcell_CLASSNAME)
(define (WorkFlowRequestHelperFactory.jsetstatic_CLASSNAME value) (set! WorkFlowRequestHelperFactory.jcell_CLASSNAME value))

(define WorkFlowRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (WorkFlowRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? WorkFlowRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! WorkFlowRequestHelperFactory.jcell_FACTORYNAME "WorkFlowHelperFactory"))
  WorkFlowRequestHelperFactory.jcell_FACTORYNAME)
(define (WorkFlowRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! WorkFlowRequestHelperFactory.jcell_FACTORYNAME value))

(define (WorkFlowRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (WorkFlowRequestHelperFactory.jnew_0)
  (define this (new WorkFlowRequestHelperFactory% [jclass "WorkFlowRequestHelperFactory"]))
  (WorkFlowRequestHelperFactory.jinit_0 this)
  this)



