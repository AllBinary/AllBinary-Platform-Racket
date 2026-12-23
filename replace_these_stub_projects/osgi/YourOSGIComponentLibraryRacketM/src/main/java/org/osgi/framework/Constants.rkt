#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define Constants%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.Constants")))
(define (Constants.jclassValue) Constants%)
(JR.registerType "Constants" Constants%)

(define Constants.jcell_BUNDLE_SYMBOLICNAME 'jnone)
(define (Constants.jstatic_BUNDLE_SYMBOLICNAME)
  (when (eq? Constants.jcell_BUNDLE_SYMBOLICNAME 'jnone) (set! Constants.jcell_BUNDLE_SYMBOLICNAME (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
  Constants.jcell_BUNDLE_SYMBOLICNAME)
(define (Constants.jsetstatic_BUNDLE_SYMBOLICNAME value) (set! Constants.jcell_BUNDLE_SYMBOLICNAME value))

(define (Constants.jinit_0 this)
  (void))
(define (Constants.jnew_0)
  (define this (new Constants% [jclass "Constants"]))
  (Constants.jinit_0 this)
  this)



