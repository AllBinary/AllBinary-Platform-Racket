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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define UsersData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.UsersData")))
(define (UsersData.jclassValue) UsersData%)
(JR.registerType "UsersData" UsersData%)

(define UsersData.jcell_NAME 'jnone)
(define (UsersData.jstatic_NAME)
  (when (eq? UsersData.jcell_NAME 'jnone) (set! UsersData.jcell_NAME "USERS_NAME"))
  UsersData.jcell_NAME)
(define (UsersData.jsetstatic_NAME value) (set! UsersData.jcell_NAME value))

(define (UsersData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UsersData.jnew_0)
  (define this (new UsersData% [jclass "UsersData"]))
  (UsersData.jinit_0 this)
  this)



