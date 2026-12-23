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
(lazy-require ["./BasicEmailQueue.rkt" (BasicEmailQueue.jm_getInstance_0)])
(provide (all-defined-out))

(define EmailQueueFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.queue.EmailQueueFactory")))
(define (EmailQueueFactory.jclassValue) EmailQueueFactory%)
(JR.registerType "EmailQueueFactory" EmailQueueFactory%)

(define EmailQueueFactory.jcell_emailQueueInterface 'jnone)
(define (EmailQueueFactory.jstatic_emailQueueInterface)
  (when (eq? EmailQueueFactory.jcell_emailQueueInterface 'jnone) (set! EmailQueueFactory.jcell_emailQueueInterface (BasicEmailQueue.jm_getInstance_0)))
  EmailQueueFactory.jcell_emailQueueInterface)
(define (EmailQueueFactory.jsetstatic_emailQueueInterface value) (set! EmailQueueFactory.jcell_emailQueueInterface value))

(define (EmailQueueFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EmailQueueFactory.jnew_0)
  (define this (new EmailQueueFactory% [jclass "EmailQueueFactory"]))
  (EmailQueueFactory.jinit_0 this)
  this)

(define (EmailQueueFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (EmailQueueFactory.jstatic_emailQueueInterface)))))



