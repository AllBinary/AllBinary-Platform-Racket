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
;; package org.allbinary.logic.communication.sql

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AbSqlData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlData")))
(define (AbSqlData.jclassValue) AbSqlData%)
(JR.registerType "AbSqlData" AbSqlData%)

(define AbSqlData.jcell_ANYSINGLECHARACTERMATCH 'jnone)
(define (AbSqlData.jstatic_ANYSINGLECHARACTERMATCH)
  (when (eq? AbSqlData.jcell_ANYSINGLECHARACTERMATCH 'jnone) (set! AbSqlData.jcell_ANYSINGLECHARACTERMATCH "_"))
  AbSqlData.jcell_ANYSINGLECHARACTERMATCH)
(define (AbSqlData.jsetstatic_ANYSINGLECHARACTERMATCH value) (set! AbSqlData.jcell_ANYSINGLECHARACTERMATCH value))

(define AbSqlData.jcell_ANYMULTICHARACTERMATCH 'jnone)
(define (AbSqlData.jstatic_ANYMULTICHARACTERMATCH)
  (when (eq? AbSqlData.jcell_ANYMULTICHARACTERMATCH 'jnone) (set! AbSqlData.jcell_ANYMULTICHARACTERMATCH "%"))
  AbSqlData.jcell_ANYMULTICHARACTERMATCH)
(define (AbSqlData.jsetstatic_ANYMULTICHARACTERMATCH value) (set! AbSqlData.jcell_ANYMULTICHARACTERMATCH value))

(define AbSqlData.jcell_MAXNUM 'jnone)
(define (AbSqlData.jstatic_MAXNUM)
  (when (eq? AbSqlData.jcell_MAXNUM 'jnone) (set! AbSqlData.jcell_MAXNUM 19))
  AbSqlData.jcell_MAXNUM)
(define (AbSqlData.jsetstatic_MAXNUM value) (set! AbSqlData.jcell_MAXNUM value))

(define AbSqlData.jcell_MINSTRING 'jnone)
(define (AbSqlData.jstatic_MINSTRING)
  (when (eq? AbSqlData.jcell_MINSTRING 'jnone) (set! AbSqlData.jcell_MINSTRING 1))
  AbSqlData.jcell_MINSTRING)
(define (AbSqlData.jsetstatic_MINSTRING value) (set! AbSqlData.jcell_MINSTRING value))

(define AbSqlData.jcell_MAXSTRING 'jnone)
(define (AbSqlData.jstatic_MAXSTRING)
  (when (eq? AbSqlData.jcell_MAXSTRING 'jnone) (set! AbSqlData.jcell_MAXSTRING 255))
  AbSqlData.jcell_MAXSTRING)
(define (AbSqlData.jsetstatic_MAXSTRING value) (set! AbSqlData.jcell_MAXSTRING value))

(define AbSqlData.jcell_MAXBLOB 'jnone)
(define (AbSqlData.jstatic_MAXBLOB)
  (when (eq? AbSqlData.jcell_MAXBLOB 'jnone) (set! AbSqlData.jcell_MAXBLOB 32000))
  AbSqlData.jcell_MAXBLOB)
(define (AbSqlData.jsetstatic_MAXBLOB value) (set! AbSqlData.jcell_MAXBLOB value))

(define (AbSqlData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AbSqlData.jnew_0)
  (define this (new AbSqlData% [jclass "AbSqlData"]))
  (AbSqlData.jinit_0 this)
  this)



