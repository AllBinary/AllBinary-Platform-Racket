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
(lazy-require ["../../admin/taghelpers/BasicOptionItemsHelperFactory.rkt" (BasicOptionItemsHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/BasicOptionItemsRequestHelperFactory.rkt" (BasicOptionItemsRequestHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define BasicOptionItemsTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.BasicOptionItemsTag")))
(define (BasicOptionItemsTag.jclassValue) BasicOptionItemsTag%)
(JR.registerType "BasicOptionItemsTag" BasicOptionItemsTag%)

(JR.registerClass! BasicOptionItemsTag% TableTag% #f)

(define (BasicOptionItemsTag.jinit_0 this)
  (TableTag.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (BasicOptionItemsHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (BasicOptionItemsRequestHelperFactory.jnew_0)))))
(define (BasicOptionItemsTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new BasicOptionItemsTag% [jclass "BasicOptionItemsTag"]))
  (BasicOptionItemsTag.jinit_0 this)
  this)



