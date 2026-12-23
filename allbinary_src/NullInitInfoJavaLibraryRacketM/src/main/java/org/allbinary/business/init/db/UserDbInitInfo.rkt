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
;; package org.allbinary.business.init.db

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DbInitInfo.rkt")
(provide (all-defined-out))
(provide (all-from-out "./DbInitInfo.rkt"))

(define UserDbInitInfo%
  (class DbInitInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.UserDbInitInfo")))
(define (UserDbInitInfo.jclassValue) UserDbInitInfo%)
(JR.registerType "UserDbInitInfo" UserDbInitInfo%)

(JR.registerClass! UserDbInitInfo% DbInitInfo% #f)

(define (UserDbInitInfo.jinit_0 this)
  (DbInitInfo.jinit_2 this JR.null #f)
    (let ()
      (let/ec jreturn
        (void))))
(define (UserDbInitInfo.jnew_0)
  (JR.clinitChain DbInitInfo%)
  (define this (new UserDbInitInfo% [jclass "UserDbInitInfo"]))
  (UserDbInitInfo.jinit_0 this)
  this)

(define (UserDbInitInfo.jinit_1 this _read)
  (DbInitInfo.jinit_2 this JR.null #f)
    (let ()
      (let/ec jreturn
        (void))))
(define (UserDbInitInfo.jnew_1 _read)
  (JR.clinitChain DbInitInfo%)
  (define this (new UserDbInitInfo% [jclass "UserDbInitInfo"]))
  (UserDbInitInfo.jinit_1 this _read)
  this)



