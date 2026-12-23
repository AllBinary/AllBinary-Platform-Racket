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

(define BasicUserRoleData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.role.BasicUserRoleData")))
(define (BasicUserRoleData.jclassValue) BasicUserRoleData%)
(JR.registerType "BasicUserRoleData" BasicUserRoleData%)

(define BasicUserRoleData.jcell_NAME 'jnone)
(define (BasicUserRoleData.jstatic_NAME)
  (when (eq? BasicUserRoleData.jcell_NAME 'jnone) (set! BasicUserRoleData.jcell_NAME "BASIC_USER_ROLE_NAME"))
  BasicUserRoleData.jcell_NAME)
(define (BasicUserRoleData.jsetstatic_NAME value) (set! BasicUserRoleData.jcell_NAME value))

(define (BasicUserRoleData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicUserRoleData.jnew_0)
  (define this (new BasicUserRoleData% [jclass "BasicUserRoleData"]))
  (BasicUserRoleData.jinit_0 this)
  this)



