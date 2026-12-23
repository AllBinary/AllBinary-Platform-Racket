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
(lazy-require ["../../admin/taghelpers/SpecialItemsHelperFactory.rkt" (SpecialItemsHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/SpecialItemsRequestHelperFactory.rkt" (SpecialItemsRequestHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define SpecialItemsTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.SpecialItemsTag")))
(define (SpecialItemsTag.jclassValue) SpecialItemsTag%)
(JR.registerType "SpecialItemsTag" SpecialItemsTag%)

(JR.registerClass! SpecialItemsTag% TableTag% #f)

(define (SpecialItemsTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (SpecialItemsHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (SpecialItemsRequestHelperFactory.jnew_0)))))
(define (SpecialItemsTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new SpecialItemsTag% [jclass "SpecialItemsTag"]))
  (SpecialItemsTag.jinit_0 this)
  this)



