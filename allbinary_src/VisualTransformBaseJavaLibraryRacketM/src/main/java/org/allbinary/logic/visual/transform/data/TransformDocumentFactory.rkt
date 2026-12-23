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
(lazy-require ["./TransformDocument.rkt" (TransformDocument.jnew_0)])
(provide (all-defined-out))

(define TransformDocumentFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.data.TransformDocumentFactory")))
(define (TransformDocumentFactory.jclassValue) TransformDocumentFactory%)
(JR.registerType "TransformDocumentFactory" TransformDocumentFactory%)

(define (TransformDocumentFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformDocumentFactory.jnew_0)
  (define this (new TransformDocumentFactory% [jclass "TransformDocumentFactory"]))
  (TransformDocumentFactory.jinit_0 this)
  this)

(define (TransformDocumentFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformDocument.jnew_0)))))



