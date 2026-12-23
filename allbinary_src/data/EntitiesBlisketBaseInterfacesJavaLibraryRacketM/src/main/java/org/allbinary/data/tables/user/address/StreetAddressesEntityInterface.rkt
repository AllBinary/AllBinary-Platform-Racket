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
;; package org.allbinary.data.tables.user.address

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"
  "../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define StreetAddressesEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.address.StreetAddressesEntityInterface")
    (define/public (jm_remove_1 _index)
      (raise (JR.newException "AbstractMethodError" "remove")))
    (define/public (jm_add_1 _address)
      (raise (JR.newException "AbstractMethodError" "add")))
    (define/public (jm_update_1 _address)
      (raise (JR.newException "AbstractMethodError" "update")))
    (define/public (jm_getLastId_0)
      (raise (JR.newException "AbstractMethodError" "getLastId")))
    (define/public (jm_getDefault_0)
      (raise (JR.newException "AbstractMethodError" "getDefault")))
    (define/public (jm_setDefault_1 _value)
      (raise (JR.newException "AbstractMethodError" "setDefault")))))
(define (StreetAddressesEntityInterface.jclassValue) StreetAddressesEntityInterface%)
(JR.registerType "StreetAddressesEntityInterface" StreetAddressesEntityInterface%)

(define (StreetAddressesEntityInterface.jinit_0 this)
  (void))
(define (StreetAddressesEntityInterface.jnew_0)
  (define this (new StreetAddressesEntityInterface% [jclass "StreetAddressesEntityInterface"]))
  (StreetAddressesEntityInterface.jinit_0 this)
  this)



