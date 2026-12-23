#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["./NullServiceReference.rkt" (NullServiceReference.jnew_0)])
(provide (all-defined-out))

(define NullServiceReferenceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.NullServiceReferenceFactory")
    (field [f_NULL_SERVICE_REFERENCE JR.null])))
(define (NullServiceReferenceFactory.jclassValue) NullServiceReferenceFactory%)
(JR.registerType "NullServiceReferenceFactory" NullServiceReferenceFactory%)

(define NullServiceReferenceFactory.jcell_instance 'jnone)
(define (NullServiceReferenceFactory.jstatic_instance)
  (when (eq? NullServiceReferenceFactory.jcell_instance 'jnone) (set! NullServiceReferenceFactory.jcell_instance (NullServiceReferenceFactory.jnew_0)))
  NullServiceReferenceFactory.jcell_instance)
(define (NullServiceReferenceFactory.jsetstatic_instance value) (set! NullServiceReferenceFactory.jcell_instance value))

(define (NullServiceReferenceFactory.jinit_0 this)
    (set-field! f_NULL_SERVICE_REFERENCE this (NullServiceReference.jnew_0))
  (void))
(define (NullServiceReferenceFactory.jnew_0)
  (define this (new NullServiceReferenceFactory% [jclass "NullServiceReferenceFactory"]))
  (NullServiceReferenceFactory.jinit_0 this)
  this)

(define (NullServiceReferenceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullServiceReferenceFactory.jstatic_instance)))))



