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
;; package org.allbinary.data.tables.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define TransformInfoEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.transform.info.TransformInfoEntityInterface")
    (define/public (jm_get_3 _name _propertiesHashMap _pageContext)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_getObjectConfigs_1 _storeName)
      (raise (JR.newException "AbstractMethodError" "getObjectConfigs")))
    (define/public (jm_getNames_1 _storeName)
      (raise (JR.newException "AbstractMethodError" "getNames")))
    (define/public (jm_delete_1 _name)
      (raise (JR.newException "AbstractMethodError" "delete")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_update_1 _updatedValues)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (TransformInfoEntityInterface.jclassValue) TransformInfoEntityInterface%)
(JR.registerType "TransformInfoEntityInterface" TransformInfoEntityInterface%)

(define (TransformInfoEntityInterface.jinit_0 this)
  (void))
(define (TransformInfoEntityInterface.jnew_0)
  (define this (new TransformInfoEntityInterface% [jclass "TransformInfoEntityInterface"]))
  (TransformInfoEntityInterface.jinit_0 this)
  this)



