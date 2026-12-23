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
;; package org.allbinary.data.tables.user

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define UserEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.UserEntityInterface")
    (define/public (jm_getAdministrators_0)
      (raise (JR.newException "AbstractMethodError" "getAdministrators")))
    (define/public (jm_getStoreManagers_1 _storeFrontInterface)
      (raise (JR.newException "AbstractMethodError" "getStoreManagers")))
    (define/public (jm_getCustomers_0)
      (raise (JR.newException "AbstractMethodError" "getCustomers")))
    (define/public (jm_getUsersWithRole_1 _userRole)
      (raise (JR.newException "AbstractMethodError" "getUsersWithRole")))
    (define/public (jm_getUsers_1 _storeFrontInterface)
      (raise (JR.newException "AbstractMethodError" "getUsers")))
    (define/public (jm_getUser_1 _userName)
      (raise (JR.newException "AbstractMethodError" "getUser")))
    (define/public (jm_login_2 _userName _password)
      (raise (JR.newException "AbstractMethodError" "login")))
    (define/public (jm_deleteWhere_2 _key _value)
      (raise (JR.newException "AbstractMethodError" "deleteWhere")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_update_2 _userName _updatedValues)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (UserEntityInterface.jclassValue) UserEntityInterface%)
(JR.registerType "UserEntityInterface" UserEntityInterface%)

(define (UserEntityInterface.jinit_0 this)
  (void))
(define (UserEntityInterface.jnew_0)
  (define this (new UserEntityInterface% [jclass "UserEntityInterface"]))
  (UserEntityInterface.jinit_0 this)
  this)



