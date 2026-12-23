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
;; package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define HeadingData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingData")))
(define (HeadingData.jclassValue) HeadingData%)
(JR.registerType "HeadingData" HeadingData%)

(define HeadingData.jcell_NAME 'jnone)
(define (HeadingData.jstatic_NAME)
  (when (eq? HeadingData.jcell_NAME 'jnone) (set! HeadingData.jcell_NAME "HEADER_NAME"))
  HeadingData.jcell_NAME)
(define (HeadingData.jsetstatic_NAME value) (set! HeadingData.jcell_NAME value))

(define (HeadingData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (HeadingData.jnew_0)
  (define this (new HeadingData% [jclass "HeadingData"]))
  (HeadingData.jinit_0 this)
  this)



