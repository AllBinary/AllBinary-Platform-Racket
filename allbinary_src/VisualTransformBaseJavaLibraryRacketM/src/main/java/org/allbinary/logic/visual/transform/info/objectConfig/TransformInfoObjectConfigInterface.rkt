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
;; package org.allbinary.logic.visual.transform.info.objectConfig

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt"))

(define TransformInfoObjectConfigInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface")
    (define/public (jm_containsView_1 _transformInfoInterface)
      (raise (JR.newException "AbstractMethodError" "containsView")))
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getTransformsGroup_1 _group)
      (raise (JR.newException "AbstractMethodError" "getTransformsGroup")))
    (define/public (jm_getTransforms_0)
      (raise (JR.newException "AbstractMethodError" "getTransforms")))
    (define/public (jm_getParentTransforms_0)
      (raise (JR.newException "AbstractMethodError" "getParentTransforms")))
    (define/public (jm_getGroupTransforms_0)
      (raise (JR.newException "AbstractMethodError" "getGroupTransforms")))
    (define/public (jm_getOutputTypeName_0)
      (raise (JR.newException "AbstractMethodError" "getOutputTypeName")))
    (define/public (jm_setOutputTypeName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setOutputTypeName")))
    (define/public (jm_getInputOutputTypeName_0)
      (raise (JR.newException "AbstractMethodError" "getInputOutputTypeName")))
    (define/public (jm_getInputOutputTypeFile_0)
      (raise (JR.newException "AbstractMethodError" "getInputOutputTypeFile")))
    (define/public (jm_getImportUriPath_0)
      (raise (JR.newException "AbstractMethodError" "getImportUriPath")))
    (define/override (jm_toString_0)
      (raise (JR.newException "AbstractMethodError" "toString")))))
(define (TransformInfoObjectConfigInterface.jclassValue) TransformInfoObjectConfigInterface%)
(JR.registerType "TransformInfoObjectConfigInterface" TransformInfoObjectConfigInterface%)

(define (TransformInfoObjectConfigInterface.jinit_0 this)
  (void))
(define (TransformInfoObjectConfigInterface.jnew_0)
  (define this (new TransformInfoObjectConfigInterface% [jclass "TransformInfoObjectConfigInterface"]))
  (TransformInfoObjectConfigInterface.jinit_0 this)
  this)



