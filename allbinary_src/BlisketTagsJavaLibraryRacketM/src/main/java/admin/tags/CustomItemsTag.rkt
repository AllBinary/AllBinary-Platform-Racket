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
(lazy-require ["../../admin/taghelpers/CustomItemsHelperFactory.rkt" (CustomItemsHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/CustomItemsRequestHelperFactory.rkt" (CustomItemsRequestHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define CustomItemsTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.CustomItemsTag")))
(define (CustomItemsTag.jclassValue) CustomItemsTag%)
(JR.registerType "CustomItemsTag" CustomItemsTag%)

(JR.registerClass! CustomItemsTag% TableTag% #f)

(define (CustomItemsTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (CustomItemsHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (CustomItemsRequestHelperFactory.jnew_0)))))
(define (CustomItemsTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new CustomItemsTag% [jclass "CustomItemsTag"]))
  (CustomItemsTag.jinit_0 this)
  this)



