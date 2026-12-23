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
;; package org.allbinary.business.user.subscription

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

(define Subscription%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.subscription.Subscription")
    (define/public (jm_isSubscribed_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
(define (Subscription.jclassValue) Subscription%)
(JR.registerType "Subscription" Subscription%)

(define (Subscription.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (Subscription.jnew_0)
  (define this (new Subscription% [jclass "Subscription"]))
  (Subscription.jinit_0 this)
  this)



