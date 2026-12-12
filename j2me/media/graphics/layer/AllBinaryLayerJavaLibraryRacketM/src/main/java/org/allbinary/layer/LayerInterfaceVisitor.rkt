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
;; package org.allbinary.layer

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LayerInterfaceVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.LayerInterfaceVisitor")
    (define/public (jm_visit_1 _layerInterface)
      (raise (JR.newException "AbstractMethodError" "visit")))))
(define (LayerInterfaceVisitor.jclassValue) LayerInterfaceVisitor%)
(JR.registerType "LayerInterfaceVisitor" LayerInterfaceVisitor%)

(define (LayerInterfaceVisitor.jinit_0 this)
  (void))
(define (LayerInterfaceVisitor.jnew_0)
  (define this (new LayerInterfaceVisitor% [jclass "LayerInterfaceVisitor"]))
  (LayerInterfaceVisitor.jinit_0 this)
  this)



