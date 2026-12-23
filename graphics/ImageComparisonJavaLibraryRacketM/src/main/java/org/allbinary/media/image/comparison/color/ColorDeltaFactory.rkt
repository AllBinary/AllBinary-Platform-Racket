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
;; package org.allbinary.media.image.comparison.color

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CacheInterfaceFactory.rkt" (CacheInterfaceFactory.jm_getInstance_2)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CachePolicyFactory.rkt" (CachePolicyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CacheTypeFactory.rkt" (CacheTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ColorDelta.rkt" (ColorDelta.jnew_2 ColorDelta.jm_getKey_2)])
(provide (all-defined-out))

(define ColorDeltaFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.color.ColorDeltaFactory")
    (field [f_logUtil JR.null])))
(define (ColorDeltaFactory.jclassValue) ColorDeltaFactory%)
(JR.registerType "ColorDeltaFactory" ColorDeltaFactory%)

(define ColorDeltaFactory.jclinit_done #f)
(define (ColorDeltaFactory.jclinit)
  (unless ColorDeltaFactory.jclinit_done
    (set! ColorDeltaFactory.jclinit_done #t)
    (ColorDeltaFactory.jinitializer)))

(JR.registerClass! ColorDeltaFactory% #f ColorDeltaFactory.jclinit)

(define ColorDeltaFactory.jcell_cacheInterface 'jnone)
(define (ColorDeltaFactory.jstatic_cacheInterface)
  (ColorDeltaFactory.jclinit)
  (when (eq? ColorDeltaFactory.jcell_cacheInterface 'jnone) (set! ColorDeltaFactory.jcell_cacheInterface JR.null))
  ColorDeltaFactory.jcell_cacheInterface)
(define (ColorDeltaFactory.jsetstatic_cacheInterface value)
  (ColorDeltaFactory.jclinit) (set! ColorDeltaFactory.jcell_cacheInterface value))

(define (ColorDeltaFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ColorDeltaFactory.jnew_0)
  (ColorDeltaFactory.jclinit)
  (define this (new ColorDeltaFactory% [jclass "ColorDeltaFactory"]))
  (ColorDeltaFactory.jinit_0 this)
  this)

(define (ColorDeltaFactory.jm_getInstance_2 _rgb1 _rgb2)
  (ColorDeltaFactory.jclinit)
    (let ([_colorDelta JR.null])
      (let/ec jreturn
        (set! _colorDelta (JR.send (ColorDeltaFactory.jstatic_cacheInterface) jm_get_1 (ColorDelta.jm_getKey_2 _rgb1 _rgb2)))
        (when (JR.null? _colorDelta)
            (begin
            (set! _colorDelta (ColorDelta.jnew_2 _rgb1 _rgb2))))
        (jreturn _colorDelta))))

(define (ColorDeltaFactory.jinitializer)
    (let ([_logUtil JR.null][_commonStrings JR.null][_STATIC_BLOCK JR.null][_instance JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _STATIC_BLOCK "Static Block")
        (set! _instance "ColorDeltaFactory")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) _instance _STATIC_BLOCK _e)))])
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) _instance _STATIC_BLOCK)
            (set! ColorDeltaFactory.jcell_cacheInterface (CacheInterfaceFactory.jm_getInstance_2 (JR.get-field f_CACHE (CacheTypeFactory.jm_getInstance_0)) (JR.get-field f_THIRTY_MINUTES_TEN_THOUSAND_MAX (CachePolicyFactory.jm_getInstance_0))))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonStrings) _instance _STATIC_BLOCK)))))



