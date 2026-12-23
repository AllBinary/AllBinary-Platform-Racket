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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "./TableTag.rkt")
(lazy-require ["../../admin/taghelpers/PermissionItemsHelperFactory.rkt" (PermissionItemsHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/PermissionItemsRequestHelperFactory.rkt" (PermissionItemsRequestHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define PermissionItemsTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.PermissionItemsTag")))
(define (PermissionItemsTag.jclassValue) PermissionItemsTag%)
(JR.registerType "PermissionItemsTag" PermissionItemsTag%)

(JR.registerClass! PermissionItemsTag% TableTag% #f)

(define (PermissionItemsTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (PermissionItemsHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (PermissionItemsRequestHelperFactory.jnew_0)))))
(define (PermissionItemsTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new PermissionItemsTag% [jclass "PermissionItemsTag"]))
  (PermissionItemsTag.jinit_0 this)
  this)



