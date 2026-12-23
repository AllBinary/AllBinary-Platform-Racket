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
;; package org.allbinary.business.user

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../org/allbinary/business/user/role/UserRoleB.rkt" (UserRoleB.jm_getRole_1)])
(lazy-require ["../../../../org/allbinary/business/user/role/UserRoleData.rkt" (UserRoleData.jstatic_NAME)])
(lazy-require ["../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define CreateUserFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.CreateUserFactory")))
(define (CreateUserFactory.jclassValue) CreateUserFactory%)
(JR.registerType "CreateUserFactory" CreateUserFactory%)

(define (CreateUserFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CreateUserFactory.jnew_0)
  (define this (new CreateUserFactory% [jclass "CreateUserFactory"]))
  (CreateUserFactory.jinit_0 this)
  this)

(define (CreateUserFactory.jm_getInstance_1 _hashMap)
    (let ([_roleString JR.null][_role JR.null])
      (let/ec jreturn
        (if (not (JR.null? _hashMap))
            (begin
            (set! _roleString (JR.send _hashMap jm_get_1 (JR.toString (UserRoleData.jstatic_NAME))))
            (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _roleString))
                (begin
                (set! _role (UserRoleB.jm_getRole_1 _roleString))
                (jreturn (JR.send (JR.send _role jm_getUserFactory_0) jm_getInstance_1 _hashMap)))
                (begin
                (raise (JR.newException "Exception" "No Role Specified")))))
            (begin
            (raise (JR.newException "Exception" "Null HashMap")))))))



