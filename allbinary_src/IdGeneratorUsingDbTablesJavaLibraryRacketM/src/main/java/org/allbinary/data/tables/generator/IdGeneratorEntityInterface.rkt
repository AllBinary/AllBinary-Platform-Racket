#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.data.tables.generator

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"
  "../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define IdGeneratorEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.generator.IdGeneratorEntityInterface")
    (define/public (jm_get_1 _name)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_deleteWhere_2 _key _value)
      (raise (JR.newException "AbstractMethodError" "deleteWhere")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_update_1 _updatedValues)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (IdGeneratorEntityInterface.jclassValue) IdGeneratorEntityInterface%)
(JR.registerType "IdGeneratorEntityInterface" IdGeneratorEntityInterface%)

(define (IdGeneratorEntityInterface.jinit_0 this)
  (void))
(define (IdGeneratorEntityInterface.jnew_0)
  (define this (new IdGeneratorEntityInterface% [jclass "IdGeneratorEntityInterface"]))
  (IdGeneratorEntityInterface.jinit_0 this)
  this)



