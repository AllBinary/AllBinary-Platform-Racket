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
;; package org.allbinary.business.category.properties

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))

(define CategoryPropertiesInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.CategoryPropertiesInterface")
    (define/public (jm_setValue_1 _value)
      (raise (JR.newException "AbstractMethodError" "setValue")))
    (define/public (jm_getValue_0)
      (raise (JR.newException "AbstractMethodError" "getValue")))
    (define/public (jm_getWebAppPath_0)
      (raise (JR.newException "AbstractMethodError" "getWebAppPath")))
    (define/public (jm_getPath_1 _categoryHierarchyInterface)
      (raise (JR.newException "AbstractMethodError" "getPath")))
    (define/public (jm_getFileName_0)
      (raise (JR.newException "AbstractMethodError" "getFileName")))
    (define/public (jm_isRoot_0)
      (raise (JR.newException "AbstractMethodError" "isRoot")))
    (define/public (jm_isRealRoot_0)
      (raise (JR.newException "AbstractMethodError" "isRealRoot")))))
(define (CategoryPropertiesInterface.jclassValue) CategoryPropertiesInterface%)
(JR.registerType "CategoryPropertiesInterface" CategoryPropertiesInterface%)

(define (CategoryPropertiesInterface.jinit_0 this)
  (void))
(define (CategoryPropertiesInterface.jnew_0)
  (define this (new CategoryPropertiesInterface% [jclass "CategoryPropertiesInterface"]))
  (CategoryPropertiesInterface.jinit_0 this)
  this)



