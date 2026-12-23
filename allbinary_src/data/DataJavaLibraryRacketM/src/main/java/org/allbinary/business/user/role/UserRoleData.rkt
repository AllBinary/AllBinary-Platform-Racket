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
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define UserRoleData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.role.UserRoleData")))
(define (UserRoleData.jclassValue) UserRoleData%)
(JR.registerType "UserRoleData" UserRoleData%)

(define UserRoleData.jcell_NAME 'jnone)
(define (UserRoleData.jstatic_NAME)
  (when (eq? UserRoleData.jcell_NAME 'jnone) (set! UserRoleData.jcell_NAME "ROLE"))
  UserRoleData.jcell_NAME)
(define (UserRoleData.jsetstatic_NAME value) (set! UserRoleData.jcell_NAME value))

(define (UserRoleData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserRoleData.jnew_0)
  (define this (new UserRoleData% [jclass "UserRoleData"]))
  (UserRoleData.jinit_0 this)
  this)



