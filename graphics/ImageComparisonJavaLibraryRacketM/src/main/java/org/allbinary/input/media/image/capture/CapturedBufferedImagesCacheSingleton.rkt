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
;; package org.allbinary.input.media.image.capture

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CacheInterfaceFactory.rkt" (CacheInterfaceFactory.jm_getInstance_2)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CachePolicyFactory.rkt" (CachePolicyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CacheTypeFactory.rkt" (CacheTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define CapturedBufferedImagesCacheSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton")
    (field [f_logUtil JR.null])))
(define (CapturedBufferedImagesCacheSingleton.jclassValue) CapturedBufferedImagesCacheSingleton%)
(JR.registerType "CapturedBufferedImagesCacheSingleton" CapturedBufferedImagesCacheSingleton%)

(define CapturedBufferedImagesCacheSingleton.jclinit_done #f)
(define (CapturedBufferedImagesCacheSingleton.jclinit)
  (unless CapturedBufferedImagesCacheSingleton.jclinit_done
    (set! CapturedBufferedImagesCacheSingleton.jclinit_done #t)
    (CapturedBufferedImagesCacheSingleton.jinitializer)))

(JR.registerClass! CapturedBufferedImagesCacheSingleton% #f CapturedBufferedImagesCacheSingleton.jclinit)

(define CapturedBufferedImagesCacheSingleton.jcell_cacheInterface 'jnone)
(define (CapturedBufferedImagesCacheSingleton.jstatic_cacheInterface)
  (CapturedBufferedImagesCacheSingleton.jclinit)
  (when (eq? CapturedBufferedImagesCacheSingleton.jcell_cacheInterface 'jnone) (set! CapturedBufferedImagesCacheSingleton.jcell_cacheInterface JR.null))
  CapturedBufferedImagesCacheSingleton.jcell_cacheInterface)
(define (CapturedBufferedImagesCacheSingleton.jsetstatic_cacheInterface value)
  (CapturedBufferedImagesCacheSingleton.jclinit) (set! CapturedBufferedImagesCacheSingleton.jcell_cacheInterface value))

(define (CapturedBufferedImagesCacheSingleton.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (CapturedBufferedImagesCacheSingleton.jnew_0)
  (CapturedBufferedImagesCacheSingleton.jclinit)
  (define this (new CapturedBufferedImagesCacheSingleton% [jclass "CapturedBufferedImagesCacheSingleton"]))
  (CapturedBufferedImagesCacheSingleton.jinit_0 this)
  this)

(define (CapturedBufferedImagesCacheSingleton.jm_getInstance_0)
  (CapturedBufferedImagesCacheSingleton.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (CapturedBufferedImagesCacheSingleton.jstatic_cacheInterface)))))

(define (CapturedBufferedImagesCacheSingleton.jinitializer)
    (let ([_logUtil JR.null][_commonStrings JR.null][_STATIC_BLOCK JR.null][_instance JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _STATIC_BLOCK "Static Block")
        (set! _instance "CapturedBufferedImagesCacheSingleton")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) _instance _STATIC_BLOCK _e)))])
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) _instance _STATIC_BLOCK)
            (set! CapturedBufferedImagesCacheSingleton.jcell_cacheInterface (CacheInterfaceFactory.jm_getInstance_2 (JR.get-field f_SET (CacheTypeFactory.jm_getInstance_0)) (JR.get-field f_ONE_MINUTE_FIVE_MAX (CachePolicyFactory.jm_getInstance_0))))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonStrings) _instance _STATIC_BLOCK)))))



