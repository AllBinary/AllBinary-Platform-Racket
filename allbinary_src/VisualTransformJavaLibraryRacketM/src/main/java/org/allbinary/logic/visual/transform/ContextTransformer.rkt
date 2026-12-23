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
;; package org.allbinary.logic.visual.transform

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BasicTransformer.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ContextUriResolver.rkt" (ContextUriResolver.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./BasicTransformer.rkt"))

(define ContextTransformer%
  (class BasicTransformer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.ContextTransformer")))
(define (ContextTransformer.jclassValue) ContextTransformer%)
(JR.registerType "ContextTransformer" ContextTransformer%)

(JR.registerClass! ContextTransformer% BasicTransformer% #f)

(define (ContextTransformer.jinit_2 this _abeClientInformation _transformInfoInterface)
  (BasicTransformer.jinit_2 this _abeClientInformation _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setURIResolver_1 (ContextUriResolver.jnew_1 (JR.send this jm_getURIResolver_0))))))
(define (ContextTransformer.jnew_2 _abeClientInformation _transformInfoInterface)
  (JR.clinitChain BasicTransformer%)
  (define this (new ContextTransformer% [jclass "ContextTransformer"]))
  (ContextTransformer.jinit_2 this _abeClientInformation _transformInfoInterface)
  this)



