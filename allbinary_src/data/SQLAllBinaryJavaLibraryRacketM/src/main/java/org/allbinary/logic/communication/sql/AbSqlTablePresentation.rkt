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
;; package org.allbinary.logic.communication.sql

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./AbSqlBasic.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AbSqlBasic.rkt"))

(define AbSqlTablePresentation%
  (class AbSqlBasic%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlTablePresentation")))
(define (AbSqlTablePresentation.jclassValue) AbSqlTablePresentation%)
(JR.registerType "AbSqlTablePresentation" AbSqlTablePresentation%)

(JR.registerClass! AbSqlTablePresentation% AbSqlBasic% #f)

(define (AbSqlTablePresentation.jinit_1 this _databaseConnectionInfoInterface)
  (AbSqlBasic.jinit_1 this _databaseConnectionInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (AbSqlTablePresentation.jnew_1 _databaseConnectionInfoInterface)
  (JR.clinitChain AbSqlBasic%)
  (define this (new AbSqlTablePresentation% [jclass "AbSqlTablePresentation"]))
  (AbSqlTablePresentation.jinit_1 this _databaseConnectionInfoInterface)
  this)



