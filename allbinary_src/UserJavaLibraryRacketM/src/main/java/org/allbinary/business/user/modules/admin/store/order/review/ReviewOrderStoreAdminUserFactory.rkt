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
;; package org.allbinary.business.user.modules.admin.store.order.review

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/business/user/UserFactoryInterface.rkt")
(lazy-require ["./ReviewOrderStoreAdminUser.rkt" (ReviewOrderStoreAdminUser.jnew_0 ReviewOrderStoreAdminUser.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/business/user/UserFactoryInterface.rkt"))

(define ReviewOrderStoreAdminUserFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ReviewOrderStoreAdminUser.jnew_0)))))
    (define/public (jm_getInstance_1 _hashMap)
    (let ()
      (let/ec jreturn
        (jreturn (ReviewOrderStoreAdminUser.jnew_1 _hashMap)))))))
(define (ReviewOrderStoreAdminUserFactory.jclassValue) ReviewOrderStoreAdminUserFactory%)
(JR.registerType "ReviewOrderStoreAdminUserFactory" ReviewOrderStoreAdminUserFactory%)

(define (ReviewOrderStoreAdminUserFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ReviewOrderStoreAdminUserFactory.jnew_0)
  (define this (new ReviewOrderStoreAdminUserFactory% [jclass "ReviewOrderStoreAdminUserFactory"]))
  (ReviewOrderStoreAdminUserFactory.jinit_0 this)
  this)



