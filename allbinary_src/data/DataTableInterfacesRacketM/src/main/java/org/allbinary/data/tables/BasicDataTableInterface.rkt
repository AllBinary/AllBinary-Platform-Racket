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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicDataTableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.BasicDataTableInterface")
    (define/public (jm_createTable_0)
      (raise (JR.newException "AbstractMethodError" "createTable")))
    (define/public (jm_dropTable_0)
      (raise (JR.newException "AbstractMethodError" "dropTable")))))
(define (BasicDataTableInterface.jclassValue) BasicDataTableInterface%)
(JR.registerType "BasicDataTableInterface" BasicDataTableInterface%)

(define (BasicDataTableInterface.jinit_0 this)
  (void))
(define (BasicDataTableInterface.jnew_0)
  (define this (new BasicDataTableInterface% [jclass "BasicDataTableInterface"]))
  (BasicDataTableInterface.jinit_0 this)
  this)



