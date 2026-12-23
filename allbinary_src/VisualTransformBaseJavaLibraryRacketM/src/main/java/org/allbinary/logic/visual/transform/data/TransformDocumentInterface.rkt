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
(provide (all-defined-out))

(define TransformDocumentInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.data.TransformDocumentInterface")
    (define/public (jm_getBaseNode_0)
      (raise (JR.newException "AbstractMethodError" "getBaseNode")))
    (define/public (jm_getDoc_0)
      (raise (JR.newException "AbstractMethodError" "getDoc")))))
(define (TransformDocumentInterface.jclassValue) TransformDocumentInterface%)
(JR.registerType "TransformDocumentInterface" TransformDocumentInterface%)

(define (TransformDocumentInterface.jinit_0 this)
  (void))
(define (TransformDocumentInterface.jnew_0)
  (define this (new TransformDocumentInterface% [jclass "TransformDocumentInterface"]))
  (TransformDocumentInterface.jinit_0 this)
  this)



