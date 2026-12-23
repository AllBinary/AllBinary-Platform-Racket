#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.util.cache

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./CacheType.rkt" (CacheType.jnew_2)])
(provide (all-defined-out))

(define CacheTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.CacheTypeFactory")
    (field [f_NO_CACHE JR.null])
    (field [f_CACHE JR.null])
    (field [f_SET JR.null])
    (field [f_CACHE_VECTOR JR.null])))
(define (CacheTypeFactory.jclassValue) CacheTypeFactory%)
(JR.registerType "CacheTypeFactory" CacheTypeFactory%)

(define CacheTypeFactory.jcell_instance 'jnone)
(define (CacheTypeFactory.jstatic_instance)
  (when (eq? CacheTypeFactory.jcell_instance 'jnone) (set! CacheTypeFactory.jcell_instance (CacheTypeFactory.jnew_0)))
  CacheTypeFactory.jcell_instance)
(define (CacheTypeFactory.jsetstatic_instance value) (set! CacheTypeFactory.jcell_instance value))

(define (CacheTypeFactory.jinit_0 this)
    (set-field! f_NO_CACHE this (CacheType.jnew_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
    (set-field! f_CACHE this (CacheType.jnew_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
    (set-field! f_SET this (CacheType.jnew_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) "Set"))
    (set-field! f_CACHE_VECTOR this (CacheType.jnew_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
  (void))
(define (CacheTypeFactory.jnew_0)
  (define this (new CacheTypeFactory% [jclass "CacheTypeFactory"]))
  (CacheTypeFactory.jinit_0 this)
  this)

(define (CacheTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CacheTypeFactory.jstatic_instance)))))



