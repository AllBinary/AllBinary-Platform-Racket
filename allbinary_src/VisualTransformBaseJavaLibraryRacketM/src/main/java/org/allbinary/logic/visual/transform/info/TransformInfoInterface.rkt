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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define TransformInfoInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoInterface")
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))
    (define/public (jm_override_1 _hashMap)
      (raise (JR.newException "AbstractMethodError" "override")))
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_setStoreName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setStoreName")))
    (define/public (jm_getStoreName_0)
      (raise (JR.newException "AbstractMethodError" "getStoreName")))
    (define/public (jm_getObjectFile_0)
      (raise (JR.newException "AbstractMethodError" "getObjectFile")))
    (define/public (jm_getObject_0)
      (raise (JR.newException "AbstractMethodError" "getObject")))
    (define/public (jm_getTemplateFilePath_0)
      (raise (JR.newException "AbstractMethodError" "getTemplateFilePath")))
    (define/public (jm_getTemplateFile_0)
      (raise (JR.newException "AbstractMethodError" "getTemplateFile")))
    (define/public (jm_getTemplate_0)
      (raise (JR.newException "AbstractMethodError" "getTemplate")))
    (define/public (jm_getDataFilePath_0)
      (raise (JR.newException "AbstractMethodError" "getDataFilePath")))
    (define/public (jm_getDataFile_0)
      (raise (JR.newException "AbstractMethodError" "getDataFile")))
    (define/public (jm_getDataDocument_0)
      (raise (JR.newException "AbstractMethodError" "getDataDocument")))
    (define/public (jm_setName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setName")))
    (define/public (jm_setObjectFile_1 _value)
      (raise (JR.newException "AbstractMethodError" "setObjectFile")))
    (define/public (jm_setObject_1 _anyType)
      (raise (JR.newException "AbstractMethodError" "setObject")))
    (define/public (jm_setObjectConfigInterface_1 _transformInfoObjectConfigInterface)
      (raise (JR.newException "AbstractMethodError" "setObjectConfigInterface")))
    (define/public (jm_getObjectConfigInterface_0)
      (raise (JR.newException "AbstractMethodError" "getObjectConfigInterface")))
    (define/public (jm_setTemplateFile_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTemplateFile")))
    (define/public (jm_setTemplate_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTemplate")))
    (define/public (jm_setDataFile_1 _value)
      (raise (JR.newException "AbstractMethodError" "setDataFile")))
    (define/public (jm_setData_1 _value)
      (raise (JR.newException "AbstractMethodError" "setData")))
    (define/public (jm_setChild_0)
      (raise (JR.newException "AbstractMethodError" "setChild")))
    (define/public (jm_isChild_0)
      (raise (JR.newException "AbstractMethodError" "isChild")))))
(define (TransformInfoInterface.jclassValue) TransformInfoInterface%)
(JR.registerType "TransformInfoInterface" TransformInfoInterface%)

(define (TransformInfoInterface.jinit_0 this)
  (void))
(define (TransformInfoInterface.jnew_0)
  (define this (new TransformInfoInterface% [jclass "TransformInfoInterface"]))
  (TransformInfoInterface.jinit_0 this)
  this)



