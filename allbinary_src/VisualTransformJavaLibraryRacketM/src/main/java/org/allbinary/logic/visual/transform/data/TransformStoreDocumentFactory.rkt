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
;; package org.allbinary.logic.visual.transform.data

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./TransformStoreDocument.rkt" (TransformStoreDocument.jnew_2 TransformStoreDocument.jnew_1)])
(provide (all-defined-out))

(define TransformStoreDocumentFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory")))
(define (TransformStoreDocumentFactory.jclassValue) TransformStoreDocumentFactory%)
(JR.registerType "TransformStoreDocumentFactory" TransformStoreDocumentFactory%)

(define (TransformStoreDocumentFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformStoreDocumentFactory.jnew_0)
  (define this (new TransformStoreDocumentFactory% [jclass "TransformStoreDocumentFactory"]))
  (TransformStoreDocumentFactory.jinit_0 this)
  this)

(define (TransformStoreDocumentFactory.jm_getInstance_2 _pageContext _weblisketSession)
    (let ()
      (let/ec jreturn
        (jreturn (TransformStoreDocument.jnew_2 _pageContext _weblisketSession)))))

(define (TransformStoreDocumentFactory.jm_getInstance_1 _searchRequest)
    (let ()
      (let/ec jreturn
        (jreturn (TransformStoreDocument.jnew_1 _searchRequest)))))



