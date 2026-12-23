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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicTableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasicTableInterface")
    (define/public (jm_drop_0)
      (raise (JR.newException "AbstractMethodError" "drop")))
    (define/public (jm_create_0)
      (raise (JR.newException "AbstractMethodError" "create")))
    (define/public (jm_restore_0)
      (raise (JR.newException "AbstractMethodError" "restore")))
    (define/public (jm_backup_0)
      (raise (JR.newException "AbstractMethodError" "backup")))))
(define (BasicTableInterface.jclassValue) BasicTableInterface%)
(JR.registerType "BasicTableInterface" BasicTableInterface%)

(define (BasicTableInterface.jinit_0 this)
  (void))
(define (BasicTableInterface.jnew_0)
  (define this (new BasicTableInterface% [jclass "BasicTableInterface"]))
  (BasicTableInterface.jinit_0 this)
  this)



