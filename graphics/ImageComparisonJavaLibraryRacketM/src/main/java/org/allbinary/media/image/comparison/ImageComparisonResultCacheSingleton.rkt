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
;; package org.allbinary.media.image.comparison

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/cache/CacheInterfaceFactory.rkt" (CacheInterfaceFactory.jm_getInstance_2)])
(lazy-require ["../../../../../org/allbinary/logic/util/cache/CachePolicyFactory.rkt" (CachePolicyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/cache/CacheTypeFactory.rkt" (CacheTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageComparisonResultCacheSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ImageComparisonResultCacheSingleton")
    (field [f_logUtil JR.null])))
(define (ImageComparisonResultCacheSingleton.jclassValue) ImageComparisonResultCacheSingleton%)
(JR.registerType "ImageComparisonResultCacheSingleton" ImageComparisonResultCacheSingleton%)

(define ImageComparisonResultCacheSingleton.jclinit_done #f)
(define (ImageComparisonResultCacheSingleton.jclinit)
  (unless ImageComparisonResultCacheSingleton.jclinit_done
    (set! ImageComparisonResultCacheSingleton.jclinit_done #t)
    (ImageComparisonResultCacheSingleton.jinitializer)))

(JR.registerClass! ImageComparisonResultCacheSingleton% #f ImageComparisonResultCacheSingleton.jclinit)

(define ImageComparisonResultCacheSingleton.jcell_cacheInterface 'jnone)
(define (ImageComparisonResultCacheSingleton.jstatic_cacheInterface)
  (ImageComparisonResultCacheSingleton.jclinit)
  (when (eq? ImageComparisonResultCacheSingleton.jcell_cacheInterface 'jnone) (set! ImageComparisonResultCacheSingleton.jcell_cacheInterface JR.null))
  ImageComparisonResultCacheSingleton.jcell_cacheInterface)
(define (ImageComparisonResultCacheSingleton.jsetstatic_cacheInterface value)
  (ImageComparisonResultCacheSingleton.jclinit) (set! ImageComparisonResultCacheSingleton.jcell_cacheInterface value))

(define (ImageComparisonResultCacheSingleton.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageComparisonResultCacheSingleton.jnew_0)
  (ImageComparisonResultCacheSingleton.jclinit)
  (define this (new ImageComparisonResultCacheSingleton% [jclass "ImageComparisonResultCacheSingleton"]))
  (ImageComparisonResultCacheSingleton.jinit_0 this)
  this)

(define (ImageComparisonResultCacheSingleton.jm_getInstance_0)
  (ImageComparisonResultCacheSingleton.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (ImageComparisonResultCacheSingleton.jstatic_cacheInterface)))))

(define (ImageComparisonResultCacheSingleton.jinitializer)
    (let ([_logUtil JR.null][_commonStrings JR.null][_STATIC_BLOCK JR.null][_instance JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _STATIC_BLOCK "Static Block")
        (set! _instance "ImageComparisonCacheSingleton")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) _instance _STATIC_BLOCK _e)))])
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) _instance _STATIC_BLOCK)
            (set! ImageComparisonResultCacheSingleton.jcell_cacheInterface (CacheInterfaceFactory.jm_getInstance_2 (JR.get-field f_CACHE (CacheTypeFactory.jm_getInstance_0)) (JR.get-field f_ONE_MINUTE_FIVE_MAX (CachePolicyFactory.jm_getInstance_0))))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonStrings) _instance _STATIC_BLOCK)))))



