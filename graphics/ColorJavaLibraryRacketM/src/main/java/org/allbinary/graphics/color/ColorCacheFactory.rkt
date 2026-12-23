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
;; package org.allbinary.graphics.color

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/util/cache/AutomaticCacheInterfaceFactory.rkt" (AutomaticCacheInterfaceFactory.jm_getInstance_3)])
(lazy-require ["../../../../org/allbinary/logic/util/cache/CachePolicyFactory.rkt" (CachePolicyFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/util/cache/CacheTypeFactory.rkt" (CacheTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ColorCacheableFactory.rkt" (ColorCacheableFactory.jnew_0)])
(provide (all-defined-out))

(define ColorCacheFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.color.ColorCacheFactory")))
(define (ColorCacheFactory.jclassValue) ColorCacheFactory%)
(JR.registerType "ColorCacheFactory" ColorCacheFactory%)

(define ColorCacheFactory.jclinit_done #f)
(define (ColorCacheFactory.jclinit)
  (unless ColorCacheFactory.jclinit_done
    (set! ColorCacheFactory.jclinit_done #t)
    (ColorCacheFactory.jinitializer)))

(JR.registerClass! ColorCacheFactory% #f ColorCacheFactory.jclinit)

(define ColorCacheFactory.jcell_cacheInterface 'jnone)
(define (ColorCacheFactory.jstatic_cacheInterface)
  (ColorCacheFactory.jclinit)
  (when (eq? ColorCacheFactory.jcell_cacheInterface 'jnone) (set! ColorCacheFactory.jcell_cacheInterface JR.null))
  ColorCacheFactory.jcell_cacheInterface)
(define (ColorCacheFactory.jsetstatic_cacheInterface value)
  (ColorCacheFactory.jclinit) (set! ColorCacheFactory.jcell_cacheInterface value))

(define (ColorCacheFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ColorCacheFactory.jnew_0)
  (ColorCacheFactory.jclinit)
  (define this (new ColorCacheFactory% [jclass "ColorCacheFactory"]))
  (ColorCacheFactory.jinit_0 this)
  this)

(define (ColorCacheFactory.jm_getInstance_0)
  (ColorCacheFactory.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (ColorCacheFactory.jstatic_cacheInterface)))))

(define (ColorCacheFactory.jinitializer)
    (let ([_logUtil JR.null][_commonStrings JR.null][_STATIC_BLOCK JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _STATIC_BLOCK "Static Block")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "org.allbinary.graphics.color.ColorCacheFactory" _STATIC_BLOCK _e)))])
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) "org.allbinary.graphics.color.ColorCacheFactory" _STATIC_BLOCK)
            (set! ColorCacheFactory.jcell_cacheInterface (AutomaticCacheInterfaceFactory.jm_getInstance_3 (ColorCacheableFactory.jnew_0) (JR.get-field f_CACHE (CacheTypeFactory.jm_getInstance_0)) (JR.get-field f_THIRTY_MINUTES_TEN_THOUSAND_MAX (CachePolicyFactory.jm_getInstance_0))))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonStrings) "org.allbinary.graphics.color.ColorCacheFactory" _STATIC_BLOCK)))))



