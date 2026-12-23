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
;; package org.allbinary.logic.util.queue

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define QueueInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.queue.QueueInterface")
    (define/public (jm_offer_1 _anyType)
      (raise (JR.newException "AbstractMethodError" "offer")))
    (define/public (jm_remove_1 _anyType)
      (raise (JR.newException "AbstractMethodError" "remove")))
    (define/public (jm_remove_0)
      (raise (JR.newException "AbstractMethodError" "remove")))))
(define (QueueInterface.jclassValue) QueueInterface%)
(JR.registerType "QueueInterface" QueueInterface%)

(define (QueueInterface.jinit_0 this)
  (void))
(define (QueueInterface.jnew_0)
  (define this (new QueueInterface% [jclass "QueueInterface"]))
  (QueueInterface.jinit_0 this)
  this)



