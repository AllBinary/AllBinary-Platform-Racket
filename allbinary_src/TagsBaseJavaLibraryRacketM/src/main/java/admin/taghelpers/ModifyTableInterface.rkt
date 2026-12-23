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

(define ModifyTableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.ModifyTableInterface")
    (define/public (jm_insert_0)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_delete_0)
      (raise (JR.newException "AbstractMethodError" "delete")))
    (define/public (jm_update_0)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (ModifyTableInterface.jclassValue) ModifyTableInterface%)
(JR.registerType "ModifyTableInterface" ModifyTableInterface%)

(define (ModifyTableInterface.jinit_0 this)
  (void))
(define (ModifyTableInterface.jnew_0)
  (define this (new ModifyTableInterface% [jclass "ModifyTableInterface"]))
  (ModifyTableInterface.jinit_0 this)
  this)



