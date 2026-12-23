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
;; package org.allbinary.data.tables.user.address.billing

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/data/tables/user/address/StreetAddressesEntity.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tables/user/address/StreetAddressesEntity.rkt"))

(define BillingAddressesEntity%
  (class StreetAddressesEntity%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.address.billing.BillingAddressesEntity")
    (field [f_TABLENAME JR.null])))
(define (BillingAddressesEntity.jclassValue) BillingAddressesEntity%)
(JR.registerType "BillingAddressesEntity" BillingAddressesEntity%)

(JR.registerClass! BillingAddressesEntity% StreetAddressesEntity% #f)

(define (BillingAddressesEntity.jinit_1 this _userName)
  (StreetAddressesEntity.jinit_1 this _userName)
    (set-field! f_TABLENAME this "billing")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_TABLENAME this)))))
(define (BillingAddressesEntity.jnew_1 _userName)
  (JR.clinitChain StreetAddressesEntity%)
  (define this (new BillingAddressesEntity% [jclass "BillingAddressesEntity"]))
  (BillingAddressesEntity.jinit_1 this _userName)
  this)



