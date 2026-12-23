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
  "../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt"
  "../../../../../org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface.rkt"))

(define TransformInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.TransformInterface")
    (define/public (jm_getTypeId_0)
      (raise (JR.newException "AbstractMethodError" "getTypeId")))
    (define/public (jm_setTransformDocumentInterface_1 _viewDocumentInterface)
      (raise (JR.newException "AbstractMethodError" "setTransformDocumentInterface")))
    (define/public (jm_getTransformDocumentInterface_0)
      (raise (JR.newException "AbstractMethodError" "getTransformDocumentInterface")))
    (define/public (jm_view_0)
      (raise (JR.newException "AbstractMethodError" "view")))))
(define (TransformInterface.jclassValue) TransformInterface%)
(JR.registerType "TransformInterface" TransformInterface%)

(define (TransformInterface.jinit_0 this)
  (void))
(define (TransformInterface.jnew_0)
  (define this (new TransformInterface% [jclass "TransformInterface"]))
  (TransformInterface.jinit_0 this)
  this)



