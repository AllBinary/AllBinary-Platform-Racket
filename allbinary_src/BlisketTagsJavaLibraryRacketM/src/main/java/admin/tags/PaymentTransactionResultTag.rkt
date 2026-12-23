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
(lazy-require ["../../admin/taghelpers/PaymentTransactionResultHelperFactory.rkt" (PaymentTransactionResultHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define PaymentTransactionResultTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.PaymentTransactionResultTag")))
(define (PaymentTransactionResultTag.jclassValue) PaymentTransactionResultTag%)
(JR.registerType "PaymentTransactionResultTag" PaymentTransactionResultTag%)

(JR.registerClass! PaymentTransactionResultTag% TableTag% #f)

(define (PaymentTransactionResultTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (PaymentTransactionResultHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (PaymentTransactionResultHelperFactory.jnew_0)))))
(define (PaymentTransactionResultTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new PaymentTransactionResultTag% [jclass "PaymentTransactionResultTag"]))
  (PaymentTransactionResultTag.jinit_0 this)
  this)



