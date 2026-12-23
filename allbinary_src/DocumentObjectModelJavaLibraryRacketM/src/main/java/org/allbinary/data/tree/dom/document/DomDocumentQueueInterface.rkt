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
;; package org.allbinary.data.tree.dom.document

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DomDocumentQueueInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.document.DomDocumentQueueInterface")
    (define/public (jm_offer_1 _domDocumentMappingInterface)
      (raise (JR.newException "AbstractMethodError" "offer")))
    (define/public (jm_remove_0)
      (raise (JR.newException "AbstractMethodError" "remove")))))
(define (DomDocumentQueueInterface.jclassValue) DomDocumentQueueInterface%)
(JR.registerType "DomDocumentQueueInterface" DomDocumentQueueInterface%)

(define (DomDocumentQueueInterface.jinit_0 this)
  (void))
(define (DomDocumentQueueInterface.jnew_0)
  (define this (new DomDocumentQueueInterface% [jclass "DomDocumentQueueInterface"]))
  (DomDocumentQueueInterface.jinit_0 this)
  this)



