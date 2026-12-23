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
  "../../java/util/HashMap.rkt"
  "./TableTag.rkt")
(lazy-require ["../../admin/taghelpers/BasicGroupItemsHelperFactory.rkt" (BasicGroupItemsHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/BasicGroupItemsRequestHelperFactory.rkt" (BasicGroupItemsRequestHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define BasicGroupItemsTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.BasicGroupItemsTag")))
(define (BasicGroupItemsTag.jclassValue) BasicGroupItemsTag%)
(JR.registerType "BasicGroupItemsTag" BasicGroupItemsTag%)

(JR.registerClass! BasicGroupItemsTag% TableTag% #f)

(define (BasicGroupItemsTag.jinit_0 this)
  (TableTag.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (BasicGroupItemsHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (BasicGroupItemsRequestHelperFactory.jnew_0)))))
(define (BasicGroupItemsTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new BasicGroupItemsTag% [jclass "BasicGroupItemsTag"]))
  (BasicGroupItemsTag.jinit_0 this)
  this)



