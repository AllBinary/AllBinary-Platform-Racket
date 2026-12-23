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
;; package org.allbinary.logic.communication.smtp

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define EmailData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.EmailData")))
(define (EmailData.jclassValue) EmailData%)
(JR.registerType "EmailData" EmailData%)

(define EmailData.jcell_SERVER 'jnone)
(define (EmailData.jstatic_SERVER)
  (when (eq? EmailData.jcell_SERVER 'jnone) (set! EmailData.jcell_SERVER "EMAIL_SERVER"))
  EmailData.jcell_SERVER)
(define (EmailData.jsetstatic_SERVER value) (set! EmailData.jcell_SERVER value))

(define EmailData.jcell_NAME 'jnone)
(define (EmailData.jstatic_NAME)
  (when (eq? EmailData.jcell_NAME 'jnone) (set! EmailData.jcell_NAME "EMAIL_NAME"))
  EmailData.jcell_NAME)
(define (EmailData.jsetstatic_NAME value) (set! EmailData.jcell_NAME value))

(define EmailData.jcell_FROM 'jnone)
(define (EmailData.jstatic_FROM)
  (when (eq? EmailData.jcell_FROM 'jnone) (set! EmailData.jcell_FROM "EMAIL_FROM"))
  EmailData.jcell_FROM)
(define (EmailData.jsetstatic_FROM value) (set! EmailData.jcell_FROM value))

(define EmailData.jcell_TO 'jnone)
(define (EmailData.jstatic_TO)
  (when (eq? EmailData.jcell_TO 'jnone) (set! EmailData.jcell_TO "EMAIL_TO"))
  EmailData.jcell_TO)
(define (EmailData.jsetstatic_TO value) (set! EmailData.jcell_TO value))

(define EmailData.jcell_CC 'jnone)
(define (EmailData.jstatic_CC)
  (when (eq? EmailData.jcell_CC 'jnone) (set! EmailData.jcell_CC "EMAIL_CC"))
  EmailData.jcell_CC)
(define (EmailData.jsetstatic_CC value) (set! EmailData.jcell_CC value))

(define EmailData.jcell_BCC 'jnone)
(define (EmailData.jstatic_BCC)
  (when (eq? EmailData.jcell_BCC 'jnone) (set! EmailData.jcell_BCC "EMAIL_BCC"))
  EmailData.jcell_BCC)
(define (EmailData.jsetstatic_BCC value) (set! EmailData.jcell_BCC value))

(define EmailData.jcell_SUBJECT 'jnone)
(define (EmailData.jstatic_SUBJECT)
  (when (eq? EmailData.jcell_SUBJECT 'jnone) (set! EmailData.jcell_SUBJECT "EMAIL_SUBJECT"))
  EmailData.jcell_SUBJECT)
(define (EmailData.jsetstatic_SUBJECT value) (set! EmailData.jcell_SUBJECT value))

(define EmailData.jcell_CONTENT 'jnone)
(define (EmailData.jstatic_CONTENT)
  (when (eq? EmailData.jcell_CONTENT 'jnone) (set! EmailData.jcell_CONTENT "EMAIL_CONTENT"))
  EmailData.jcell_CONTENT)
(define (EmailData.jsetstatic_CONTENT value) (set! EmailData.jcell_CONTENT value))

(define (EmailData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EmailData.jnew_0)
  (define this (new EmailData% [jclass "EmailData"]))
  (EmailData.jinit_0 this)
  this)



