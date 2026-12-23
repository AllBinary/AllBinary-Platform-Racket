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
;; package org.allbinary.business.user.modules.admin.store.customer

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/business/user/UserFactoryInterface.rkt")
(lazy-require ["./CustomerStoreAdminUser.rkt" (CustomerStoreAdminUser.jnew_0 CustomerStoreAdminUser.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/business/user/UserFactoryInterface.rkt"))

(define CustomerStoreAdminUserFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CustomerStoreAdminUser.jnew_0)))))
    (define/public (jm_getInstance_1 _hashMap)
    (let ()
      (let/ec jreturn
        (jreturn (CustomerStoreAdminUser.jnew_1 _hashMap)))))))
(define (CustomerStoreAdminUserFactory.jclassValue) CustomerStoreAdminUserFactory%)
(JR.registerType "CustomerStoreAdminUserFactory" CustomerStoreAdminUserFactory%)

(define (CustomerStoreAdminUserFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CustomerStoreAdminUserFactory.jnew_0)
  (define this (new CustomerStoreAdminUserFactory% [jclass "CustomerStoreAdminUserFactory"]))
  (CustomerStoreAdminUserFactory.jinit_0 this)
  this)



