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
;; package org.allbinary.globals

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define UrlGlobalsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.globals.UrlGlobalsData")))
(define (UrlGlobalsData.jclassValue) UrlGlobalsData%)
(JR.registerType "UrlGlobalsData" UrlGlobalsData%)

(define UrlGlobalsData.jcell_NAME 'jnone)
(define (UrlGlobalsData.jstatic_NAME)
  (when (eq? UrlGlobalsData.jcell_NAME 'jnone) (set! UrlGlobalsData.jcell_NAME "URLGLOBALS_NAME"))
  UrlGlobalsData.jcell_NAME)
(define (UrlGlobalsData.jsetstatic_NAME value) (set! UrlGlobalsData.jcell_NAME value))

(define UrlGlobalsData.jcell_WEBAPPPATH 'jnone)
(define (UrlGlobalsData.jstatic_WEBAPPPATH)
  (when (eq? UrlGlobalsData.jcell_WEBAPPPATH 'jnone) (set! UrlGlobalsData.jcell_WEBAPPPATH "URLGLOBALS_WEBAPPPATH"))
  UrlGlobalsData.jcell_WEBAPPPATH)
(define (UrlGlobalsData.jsetstatic_WEBAPPPATH value) (set! UrlGlobalsData.jcell_WEBAPPPATH value))

(define UrlGlobalsData.jcell_TESTINGMODE 'jnone)
(define (UrlGlobalsData.jstatic_TESTINGMODE)
  (when (eq? UrlGlobalsData.jcell_TESTINGMODE 'jnone) (set! UrlGlobalsData.jcell_TESTINGMODE "URLGLOBALS_TESTINGMODE"))
  UrlGlobalsData.jcell_TESTINGMODE)
(define (UrlGlobalsData.jsetstatic_TESTINGMODE value) (set! UrlGlobalsData.jcell_TESTINGMODE value))

(define UrlGlobalsData.jcell_TESTINGHTMLPATH 'jnone)
(define (UrlGlobalsData.jstatic_TESTINGHTMLPATH)
  (when (eq? UrlGlobalsData.jcell_TESTINGHTMLPATH 'jnone) (set! UrlGlobalsData.jcell_TESTINGHTMLPATH "URLGLOBALS_TESTINGHTMLPATH"))
  UrlGlobalsData.jcell_TESTINGHTMLPATH)
(define (UrlGlobalsData.jsetstatic_TESTINGHTMLPATH value) (set! UrlGlobalsData.jcell_TESTINGHTMLPATH value))

(define UrlGlobalsData.jcell_MAINPATH 'jnone)
(define (UrlGlobalsData.jstatic_MAINPATH)
  (when (eq? UrlGlobalsData.jcell_MAINPATH 'jnone) (set! UrlGlobalsData.jcell_MAINPATH "URLGLOBALS_MAINPATH"))
  UrlGlobalsData.jcell_MAINPATH)
(define (UrlGlobalsData.jsetstatic_MAINPATH value) (set! UrlGlobalsData.jcell_MAINPATH value))

(define (UrlGlobalsData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UrlGlobalsData.jnew_0)
  (define this (new UrlGlobalsData% [jclass "UrlGlobalsData"]))
  (UrlGlobalsData.jinit_0 this)
  this)



