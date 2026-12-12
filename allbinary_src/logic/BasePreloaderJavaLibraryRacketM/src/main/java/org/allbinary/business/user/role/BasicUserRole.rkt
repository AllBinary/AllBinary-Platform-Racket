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
  "../../../../../java/io/Serializable.rkt")
(lazy-require ["./BasicUserRoles.rkt" (BasicUserRoles.jm_getInstance_0)])
(provide (all-defined-out))

(define BasicUserRole%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.role.BasicUserRole")
    (field [f_m_int_RoleId 0])
    (field [f_role JR.null])
    (field [f_displayValue JR.null])
    (field [f_sessionTimeout 0])
    (field [f_sessionInactivityTimeout 0])
    (define/public (jm_getRoleId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_m_int_RoleId this)))))
    (define/public (jm_getRole_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_role this)))))
    (define/public (jm_getSessionTimeout_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sessionTimeout this)))))
    (define/public (jm_getSessionInactivityTimeout_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sessionInactivityTimeout this)))))
    (define/override (jm_equals_1 _basicUserRole)
    (let ()
      (let/ec jreturn
        (when (= (JR.send this jm_getRoleId_0) (JR.send _basicUserRole jm_getRoleId_0))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getRole_0)))))))
(define (BasicUserRole.jclassValue) BasicUserRole%)
(JR.registerType "BasicUserRole" BasicUserRole%)

(define (BasicUserRole.jinit_4 this _aRole _a_int_RoleId _aSessionTimeout _aSessionInactivityTimeout)
  (BasicUserRole.jinit_5 this _aRole _aRole _a_int_RoleId _aSessionTimeout _aSessionInactivityTimeout)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicUserRole.jnew_4 _aRole _a_int_RoleId _aSessionTimeout _aSessionInactivityTimeout)
  (define this (new BasicUserRole% [jclass "BasicUserRole"]))
  (BasicUserRole.jinit_4 this _aRole _a_int_RoleId _aSessionTimeout _aSessionInactivityTimeout)
  this)

(define (BasicUserRole.jinit_5 this _aRole _aDisplayValue _a_int_RoleId _aSessionTimeout _aSessionInactivityTimeout)
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_m_int_RoleId this _a_int_RoleId)
        (JR.set-field! f_role this _aRole)
        (JR.set-field! f_displayValue this _aDisplayValue)
        (JR.set-field! f_sessionTimeout this _aSessionTimeout)
        (JR.set-field! f_sessionInactivityTimeout this _aSessionInactivityTimeout)
        (JR.send (JR.get-field f_roleVector (BasicUserRoles.jm_getInstance_0)) jm_add_1 this))))
(define (BasicUserRole.jnew_5 _aRole _aDisplayValue _a_int_RoleId _aSessionTimeout _aSessionInactivityTimeout)
  (define this (new BasicUserRole% [jclass "BasicUserRole"]))
  (BasicUserRole.jinit_5 this _aRole _aDisplayValue _a_int_RoleId _aSessionTimeout _aSessionInactivityTimeout)
  this)



