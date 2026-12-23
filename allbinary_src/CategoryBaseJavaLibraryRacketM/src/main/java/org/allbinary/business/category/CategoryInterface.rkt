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
;; package org.allbinary.business.category

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))

(define CategoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.CategoryInterface")
    (define/public (jm_getChildNodes_0)
      (raise (JR.newException "AbstractMethodError" "getChildNodes")))
    (define/public (jm_addChildProperty_1 _categoryPropertiesInterface)
      (raise (JR.newException "AbstractMethodError" "addChildProperty")))
    (define/public (jm_addChild_1 _categoryInterface)
      (raise (JR.newException "AbstractMethodError" "addChild")))
    (define/public (jm_removeChild_1 _categoryInterface)
      (raise (JR.newException "AbstractMethodError" "removeChild")))
    (define/public (jm_isLeaf_0)
      (raise (JR.newException "AbstractMethodError" "isLeaf")))
    (define/public (jm_getProperties_0)
      (raise (JR.newException "AbstractMethodError" "getProperties")))
    (define/public (jm_setProperties_1 _categoryPropertiesInterface)
      (raise (JR.newException "AbstractMethodError" "setProperties")))
    (define/public (jm_getHierarchy_0)
      (raise (JR.newException "AbstractMethodError" "getHierarchy")))
    (define/public (jm_setHierarchy_1 _categoryHierarchyInterface)
      (raise (JR.newException "AbstractMethodError" "setHierarchy")))
    (define/public (jm_getPath_0)
      (raise (JR.newException "AbstractMethodError" "getPath")))
    (define/public (jm_getFilePath_0)
      (raise (JR.newException "AbstractMethodError" "getFilePath")))
    (define/public (jm_getWebAppPath_0)
      (raise (JR.newException "AbstractMethodError" "getWebAppPath")))
    (define/public (jm_getRootFilePath_0)
      (raise (JR.newException "AbstractMethodError" "getRootFilePath")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (CategoryInterface.jclassValue) CategoryInterface%)
(JR.registerType "CategoryInterface" CategoryInterface%)

(define (CategoryInterface.jinit_0 this)
  (void))
(define (CategoryInterface.jnew_0)
  (define this (new CategoryInterface% [jclass "CategoryInterface"]))
  (CategoryInterface.jinit_0 this)
  this)



