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
(provide (all-defined-out))

(define UserRole%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.role.UserRole")
    (field [f_basicUserRole JR.null])
    (field [f_userFactoryInterface JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_basicUserRole this) jm_toString_0)))))
    (define/public (jm_getBasicUserRole_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicUserRole this)))))
    (define/public (jm_getUserFactory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userFactoryInterface this)))))
    (define/public (jm_getSessionTimeout_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_basicUserRole this) jm_getSessionTimeout_0)))))
    (define/public (jm_getSessionInactivityTimeout_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_basicUserRole this) jm_getSessionInactivityTimeout_0)))))))
(define (UserRole.jclassValue) UserRole%)
(JR.registerType "UserRole" UserRole%)

(define (UserRole.jinit_2 this _aBasicUserRole _aUserFactoryInterface)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicUserRole this _aBasicUserRole)
        (JR.set-field! f_userFactoryInterface this _aUserFactoryInterface))))
(define (UserRole.jnew_2 _aBasicUserRole _aUserFactoryInterface)
  (define this (new UserRole% [jclass "UserRole"]))
  (UserRole.jinit_2 this _aBasicUserRole _aUserFactoryInterface)
  this)



