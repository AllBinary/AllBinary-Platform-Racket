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
;; package org.allbinary.logic.util.cache

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/util/BasicArrayListD.rkt"
  "./CacheableInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/util/BasicArrayListD.rkt"))
(provide (all-from-out "./CacheableInterface.rkt"))

(define BasicArrayListCacheable%
  (class BasicArrayListD%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.BasicArrayListCacheable")
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
(define (BasicArrayListCacheable.jclassValue) BasicArrayListCacheable%)
(JR.registerType "BasicArrayListCacheable" BasicArrayListCacheable%)

(JR.registerClass! BasicArrayListCacheable% BasicArrayListD% #f)

(define (BasicArrayListCacheable.jinit_0 this)
  (BasicArrayListD.jinit_0 this)
  (void))
(define (BasicArrayListCacheable.jnew_0)
  (JR.clinitChain BasicArrayListD%)
  (define this (new BasicArrayListCacheable% [jclass "BasicArrayListCacheable"]))
  (BasicArrayListCacheable.jinit_0 this)
  this)



