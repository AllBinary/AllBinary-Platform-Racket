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
;; package org.allbinary.data.tables

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt")
(provide (all-defined-out))

(define TableMappingInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.TableMappingInterface")
    (define/public (jm_getKey_0)
      (raise (JR.newException "AbstractMethodError" "getKey")))
    (define/public (jm_toVector_0)
      (raise (JR.newException "AbstractMethodError" "toVector")))
    (define/public (jm_toHashMap_0)
      (raise (JR.newException "AbstractMethodError" "toHashMap")))))
(define (TableMappingInterface.jclassValue) TableMappingInterface%)
(JR.registerType "TableMappingInterface" TableMappingInterface%)

(define (TableMappingInterface.jinit_0 this)
  (void))
(define (TableMappingInterface.jnew_0)
  (define this (new TableMappingInterface% [jclass "TableMappingInterface"]))
  (TableMappingInterface.jinit_0 this)
  this)



