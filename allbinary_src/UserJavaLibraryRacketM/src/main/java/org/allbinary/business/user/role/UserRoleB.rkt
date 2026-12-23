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
;; package org.allbinary.business.user.role

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./UserRole.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["./UserRoleFactory.rkt" (UserRoleFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./UserRole.rkt"))

(define UserRoleB%
  (class UserRole%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.role.UserRoleB")))
(define (UserRoleB.jclassValue) UserRoleB%)
(JR.registerType "UserRoleB" UserRoleB%)

(JR.registerClass! UserRoleB% UserRole% #f)

(define UserRoleB.jcell_roleVector 'jnone)
(define (UserRoleB.jstatic_roleVector)
  (JR.clinitChain UserRole%)
  (when (eq? UserRoleB.jcell_roleVector 'jnone) (set! UserRoleB.jcell_roleVector (BasicArrayListD.jnew_0)))
  UserRoleB.jcell_roleVector)
(define (UserRoleB.jsetstatic_roleVector value)
  (JR.clinitChain UserRole%) (set! UserRoleB.jcell_roleVector value))

(define (UserRoleB.jinit_2 this _aBasicUserRole _aUserFactoryInterface)
  (UserRole.jinit_2 this _aBasicUserRole _aUserFactoryInterface)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (UserRoleB.jstatic_roleVector) jm_add_1 this))))
(define (UserRoleB.jnew_2 _aBasicUserRole _aUserFactoryInterface)
  (JR.clinitChain UserRole%)
  (define this (new UserRoleB% [jclass "UserRoleB"]))
  (UserRoleB.jinit_2 this _aBasicUserRole _aUserFactoryInterface)
  this)

(define (UserRoleB.jm_getRole_1 _role)
  (JR.clinitChain UserRole%)
    (let ([_roleVector JR.null][_size JR.null][_userRole JR.null][_index JR.null])
      (let/ec jreturn
        (UserRoleFactory.jm_getInstance_0)
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _role))
            (begin
            (set! _roleVector (UserRoleB.jm_getAll_0))
            (set! _size (JR.send _roleVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _userRole (JR.send _roleVector jm_get_1 _index))
                (when (eq? (JR.compareTo _role (JR.send _userRole jm_toString_0)) 0)
                    (begin
                    (jreturn _userRole))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (raise (JR.newException "Exception" (JR.concat "Unable to get role - Unknown Role = " _role))))))

(define (UserRoleB.jm_getAll_0)
  (JR.clinitChain UserRole%)
    (let ()
      (let/ec jreturn
        (UserRoleFactory.jm_getInstance_0)
        (jreturn (UserRoleB.jstatic_roleVector)))))



