#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.business.context.configuration

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ContextConfigurationPathUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.configuration.ContextConfigurationPathUtil")))
(define (ContextConfigurationPathUtil.jclassValue) ContextConfigurationPathUtil%)
(JR.registerType "ContextConfigurationPathUtil" ContextConfigurationPathUtil%)

(define (ContextConfigurationPathUtil.jinit_0 this)
  (void))
(define (ContextConfigurationPathUtil.jnew_0)
  (define this (new ContextConfigurationPathUtil% [jclass "ContextConfigurationPathUtil"]))
  (ContextConfigurationPathUtil.jinit_0 this)
  this)

(define (ContextConfigurationPathUtil.jm_getAbFile_1 _contextName)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))

(define (ContextConfigurationPathUtil.jm_getAbPath_1 _contextName)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))

(define (ContextConfigurationPathUtil.jm_getPath_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))

(define (ContextConfigurationPathUtil.jm_getFileName_1 _contextName)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))



