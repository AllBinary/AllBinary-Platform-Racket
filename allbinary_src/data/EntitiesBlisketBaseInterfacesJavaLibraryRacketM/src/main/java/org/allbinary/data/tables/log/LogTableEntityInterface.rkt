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
;; package org.allbinary.data.tables.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define LogTableEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.log.LogTableEntityInterface")
    (define/public (jm_deleteWhere_2 _key _value)
      (raise (JR.newException "AbstractMethodError" "deleteWhere")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))))
(define (LogTableEntityInterface.jclassValue) LogTableEntityInterface%)
(JR.registerType "LogTableEntityInterface" LogTableEntityInterface%)

(define (LogTableEntityInterface.jinit_0 this)
  (void))
(define (LogTableEntityInterface.jnew_0)
  (define this (new LogTableEntityInterface% [jclass "LogTableEntityInterface"]))
  (LogTableEntityInterface.jinit_0 this)
  this)



