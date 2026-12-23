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
(lazy-require ["./TransformHttpRequestDocument.rkt" (TransformHttpRequestDocument.jnew_2)])
(provide (all-defined-out))

(define TransformHttpRequestDocumentFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory")))
(define (TransformHttpRequestDocumentFactory.jclassValue) TransformHttpRequestDocumentFactory%)
(JR.registerType "TransformHttpRequestDocumentFactory" TransformHttpRequestDocumentFactory%)

(define (TransformHttpRequestDocumentFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformHttpRequestDocumentFactory.jnew_0)
  (define this (new TransformHttpRequestDocumentFactory% [jclass "TransformHttpRequestDocumentFactory"]))
  (TransformHttpRequestDocumentFactory.jinit_0 this)
  this)

(define (TransformHttpRequestDocumentFactory.jm_getInstance_2 _pageContext _weblisketSession)
    (let ()
      (let/ec jreturn
        (jreturn (TransformHttpRequestDocument.jnew_2 _pageContext _weblisketSession)))))



