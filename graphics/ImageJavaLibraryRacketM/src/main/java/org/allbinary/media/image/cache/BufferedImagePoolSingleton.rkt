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
;; package org.allbinary.media.image.cache

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/cache/CachePolicyFactory.rkt" (CachePolicyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/cache/PoolInterfaceFactory.rkt" (PoolInterfaceFactory.jm_getInstance_3)])
(lazy-require ["../../../../../org/allbinary/logic/util/cache/PoolTypeFactory.rkt" (PoolTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./BufferedImageCacheableFactory.rkt" (BufferedImageCacheableFactory.jnew_0)])
(provide (all-defined-out))

(define BufferedImagePoolSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.cache.BufferedImagePoolSingleton")))
(define (BufferedImagePoolSingleton.jclassValue) BufferedImagePoolSingleton%)
(JR.registerType "BufferedImagePoolSingleton" BufferedImagePoolSingleton%)

(define BufferedImagePoolSingleton.jclinit_done #f)
(define (BufferedImagePoolSingleton.jclinit)
  (unless BufferedImagePoolSingleton.jclinit_done
    (set! BufferedImagePoolSingleton.jclinit_done #t)
    (BufferedImagePoolSingleton.jinitializer)))

(JR.registerClass! BufferedImagePoolSingleton% #f BufferedImagePoolSingleton.jclinit)

(define BufferedImagePoolSingleton.jcell_poolInterface 'jnone)
(define (BufferedImagePoolSingleton.jstatic_poolInterface)
  (BufferedImagePoolSingleton.jclinit)
  (when (eq? BufferedImagePoolSingleton.jcell_poolInterface 'jnone) (set! BufferedImagePoolSingleton.jcell_poolInterface JR.null))
  BufferedImagePoolSingleton.jcell_poolInterface)
(define (BufferedImagePoolSingleton.jsetstatic_poolInterface value)
  (BufferedImagePoolSingleton.jclinit) (set! BufferedImagePoolSingleton.jcell_poolInterface value))

(define (BufferedImagePoolSingleton.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BufferedImagePoolSingleton.jnew_0)
  (BufferedImagePoolSingleton.jclinit)
  (define this (new BufferedImagePoolSingleton% [jclass "BufferedImagePoolSingleton"]))
  (BufferedImagePoolSingleton.jinit_0 this)
  this)

(define (BufferedImagePoolSingleton.jm_getInstance_0)
  (BufferedImagePoolSingleton.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (BufferedImagePoolSingleton.jstatic_poolInterface)))))

(define (BufferedImagePoolSingleton.jinitializer)
    (let ([_logUtil JR.null][_commonStrings JR.null][_STATIC_BLOCK JR.null][_instance JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _STATIC_BLOCK "Static Block")
        (set! _instance "BufferedImagePoolSingleton")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) _instance _STATIC_BLOCK _e)))])
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) _instance _STATIC_BLOCK)
            (set! BufferedImagePoolSingleton.jcell_poolInterface (PoolInterfaceFactory.jm_getInstance_3 (BufferedImageCacheableFactory.jnew_0) (JR.get-field f_VECTOR_POOL (PoolTypeFactory.jm_getInstance_0)) (JR.get-field f_MAX_TIME_THOUSAND_MAX (CachePolicyFactory.jm_getInstance_0))))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonStrings) _instance _STATIC_BLOCK)))))



