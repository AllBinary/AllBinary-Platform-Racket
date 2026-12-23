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
;; package org.allbinary.logic.communication.http.request.session

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define WeblisketSessionData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.session.WeblisketSessionData")))
(define (WeblisketSessionData.jclassValue) WeblisketSessionData%)
(JR.registerType "WeblisketSessionData" WeblisketSessionData%)

(define WeblisketSessionData.jcell_INVALIDATESESSION 'jnone)
(define (WeblisketSessionData.jstatic_INVALIDATESESSION)
  (when (eq? WeblisketSessionData.jcell_INVALIDATESESSION 'jnone) (set! WeblisketSessionData.jcell_INVALIDATESESSION "SESSION_INVALIDATE_SESSION"))
  WeblisketSessionData.jcell_INVALIDATESESSION)
(define (WeblisketSessionData.jsetstatic_INVALIDATESESSION value) (set! WeblisketSessionData.jcell_INVALIDATESESSION value))

(define WeblisketSessionData.jcell_ATTEMPTS 'jnone)
(define (WeblisketSessionData.jstatic_ATTEMPTS)
  (when (eq? WeblisketSessionData.jcell_ATTEMPTS 'jnone) (set! WeblisketSessionData.jcell_ATTEMPTS "SESSION_ATTEMPTS"))
  WeblisketSessionData.jcell_ATTEMPTS)
(define (WeblisketSessionData.jsetstatic_ATTEMPTS value) (set! WeblisketSessionData.jcell_ATTEMPTS value))

(define WeblisketSessionData.jcell_TIMEOUT 'jnone)
(define (WeblisketSessionData.jstatic_TIMEOUT)
  (when (eq? WeblisketSessionData.jcell_TIMEOUT 'jnone) (set! WeblisketSessionData.jcell_TIMEOUT "SESSION_TIMEOUT"))
  WeblisketSessionData.jcell_TIMEOUT)
(define (WeblisketSessionData.jsetstatic_TIMEOUT value) (set! WeblisketSessionData.jcell_TIMEOUT value))

(define WeblisketSessionData.jcell_REMOVABLEUSERNAME 'jnone)
(define (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)
  (when (eq? WeblisketSessionData.jcell_REMOVABLEUSERNAME 'jnone) (set! WeblisketSessionData.jcell_REMOVABLEUSERNAME "SESSION_REMOVABLE_USER_NAME"))
  WeblisketSessionData.jcell_REMOVABLEUSERNAME)
(define (WeblisketSessionData.jsetstatic_REMOVABLEUSERNAME value) (set! WeblisketSessionData.jcell_REMOVABLEUSERNAME value))

(define WeblisketSessionData.jcell_REMOVABLEPASSWORD 'jnone)
(define (WeblisketSessionData.jstatic_REMOVABLEPASSWORD)
  (when (eq? WeblisketSessionData.jcell_REMOVABLEPASSWORD 'jnone) (set! WeblisketSessionData.jcell_REMOVABLEPASSWORD "SESSION_REMOVABLE_PASSWORD"))
  WeblisketSessionData.jcell_REMOVABLEPASSWORD)
(define (WeblisketSessionData.jsetstatic_REMOVABLEPASSWORD value) (set! WeblisketSessionData.jcell_REMOVABLEPASSWORD value))

(define WeblisketSessionData.jcell_REMOVABLENEWPASSWORD 'jnone)
(define (WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD)
  (when (eq? WeblisketSessionData.jcell_REMOVABLENEWPASSWORD 'jnone) (set! WeblisketSessionData.jcell_REMOVABLENEWPASSWORD "SESSION_REMOVABLE_NEW_PASSWORD"))
  WeblisketSessionData.jcell_REMOVABLENEWPASSWORD)
(define (WeblisketSessionData.jsetstatic_REMOVABLENEWPASSWORD value) (set! WeblisketSessionData.jcell_REMOVABLENEWPASSWORD value))

(define WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD 'jnone)
(define (WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD)
  (when (eq? WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD 'jnone) (set! WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"))
  WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD)
(define (WeblisketSessionData.jsetstatic_REMOVABLEREENTERNEWPASSWORD value) (set! WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD value))

(define WeblisketSessionData.jcell_AUTHENTICATED 'jnone)
(define (WeblisketSessionData.jstatic_AUTHENTICATED)
  (when (eq? WeblisketSessionData.jcell_AUTHENTICATED 'jnone) (set! WeblisketSessionData.jcell_AUTHENTICATED "SESSION_AUTHENTICATED"))
  WeblisketSessionData.jcell_AUTHENTICATED)
(define (WeblisketSessionData.jsetstatic_AUTHENTICATED value) (set! WeblisketSessionData.jcell_AUTHENTICATED value))

(define (WeblisketSessionData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (WeblisketSessionData.jnew_0)
  (define this (new WeblisketSessionData% [jclass "WeblisketSessionData"]))
  (WeblisketSessionData.jinit_0 this)
  this)



