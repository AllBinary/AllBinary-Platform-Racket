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
;; package org.allbinary.logic.communication.smtp.queue

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define EmailQueueInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.queue.EmailQueueInterface")
    (define/public (jm_offer_1 _emailInterface)
      (raise (JR.newException "AbstractMethodError" "offer")))
    (define/public (jm_remove_0)
      (raise (JR.newException "AbstractMethodError" "remove")))))
(define (EmailQueueInterface.jclassValue) EmailQueueInterface%)
(JR.registerType "EmailQueueInterface" EmailQueueInterface%)

(define (EmailQueueInterface.jinit_0 this)
  (void))
(define (EmailQueueInterface.jnew_0)
  (define this (new EmailQueueInterface% [jclass "EmailQueueInterface"]))
  (EmailQueueInterface.jinit_0 this)
  this)



