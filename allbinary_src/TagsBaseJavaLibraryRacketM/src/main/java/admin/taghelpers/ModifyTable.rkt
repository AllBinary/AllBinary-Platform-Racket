#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "../../allbinary_java.rkt"
  "./ModifyTableInterface.rkt")
(lazy-require ["../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../tags/TagStrings.rkt" (TagStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTableInterface.rkt"))

(define ModifyTable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.ModifyTable")
    (field [f_commonStrings JR.null])
    (field [f_tagStrings JR.null])
    (define/public (jm_insert_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_delete_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (ModifyTable.jclassValue) ModifyTable%)
(JR.registerType "ModifyTable" ModifyTable%)

(define (ModifyTable.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_tagStrings this (TagStrings.jm_getInstance_0))
  (void))
(define (ModifyTable.jnew_0)
  (define this (new ModifyTable% [jclass "ModifyTable"]))
  (ModifyTable.jinit_0 this)
  this)



