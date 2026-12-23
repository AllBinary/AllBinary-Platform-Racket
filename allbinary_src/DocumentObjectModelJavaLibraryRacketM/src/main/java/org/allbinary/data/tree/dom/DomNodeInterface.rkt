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
;; package org.allbinary.data.tree.dom

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DomNodeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.DomNodeInterface")
    (define/public (jm_toXmlNode_1 _document)
      (raise (JR.newException "AbstractMethodError" "toXmlNode")))))
(define (DomNodeInterface.jclassValue) DomNodeInterface%)
(JR.registerType "DomNodeInterface" DomNodeInterface%)

(define (DomNodeInterface.jinit_0 this)
  (void))
(define (DomNodeInterface.jnew_0)
  (define this (new DomNodeInterface% [jclass "DomNodeInterface"]))
  (DomNodeInterface.jinit_0 this)
  this)



