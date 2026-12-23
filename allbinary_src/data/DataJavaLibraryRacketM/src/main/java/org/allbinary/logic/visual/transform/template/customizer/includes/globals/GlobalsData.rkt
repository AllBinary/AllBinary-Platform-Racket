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
;; package org.allbinary.logic.visual.transform.template.customizer.includes.globals

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GlobalsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsData")))
(define (GlobalsData.jclassValue) GlobalsData%)
(JR.registerType "GlobalsData" GlobalsData%)

(define GlobalsData.jcell_NAME 'jnone)
(define (GlobalsData.jstatic_NAME)
  (when (eq? GlobalsData.jcell_NAME 'jnone) (set! GlobalsData.jcell_NAME "GLOBALS_NAME"))
  GlobalsData.jcell_NAME)
(define (GlobalsData.jsetstatic_NAME value) (set! GlobalsData.jcell_NAME value))

(define (GlobalsData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GlobalsData.jnew_0)
  (define this (new GlobalsData% [jclass "GlobalsData"]))
  (GlobalsData.jinit_0 this)
  this)



