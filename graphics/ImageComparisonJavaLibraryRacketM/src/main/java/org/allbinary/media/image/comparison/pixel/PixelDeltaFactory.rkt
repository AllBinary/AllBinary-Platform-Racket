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
;; package org.allbinary.media.image.comparison.pixel

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CacheInterfaceFactory.rkt" (CacheInterfaceFactory.jm_getInstance_2)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CachePolicyFactory.rkt" (CachePolicyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CacheTypeFactory.rkt" (CacheTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/comparison/color/ColorDeltaFactory.rkt" (ColorDeltaFactory.jm_getInstance_2)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./PixelDelta.rkt" (PixelDelta.jnew_2 PixelDelta.jm_getKey_2)])
(provide (all-defined-out))

(define PixelDeltaFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.pixel.PixelDeltaFactory")
    (field [f_logUtil JR.null])))
(define (PixelDeltaFactory.jclassValue) PixelDeltaFactory%)
(JR.registerType "PixelDeltaFactory" PixelDeltaFactory%)

(define PixelDeltaFactory.jclinit_done #f)
(define (PixelDeltaFactory.jclinit)
  (unless PixelDeltaFactory.jclinit_done
    (set! PixelDeltaFactory.jclinit_done #t)
    (PixelDeltaFactory.jinitializer)))

(JR.registerClass! PixelDeltaFactory% #f PixelDeltaFactory.jclinit)

(define PixelDeltaFactory.jcell_cacheInterface 'jnone)
(define (PixelDeltaFactory.jstatic_cacheInterface)
  (PixelDeltaFactory.jclinit)
  (when (eq? PixelDeltaFactory.jcell_cacheInterface 'jnone) (set! PixelDeltaFactory.jcell_cacheInterface JR.null))
  PixelDeltaFactory.jcell_cacheInterface)
(define (PixelDeltaFactory.jsetstatic_cacheInterface value)
  (PixelDeltaFactory.jclinit) (set! PixelDeltaFactory.jcell_cacheInterface value))

(define (PixelDeltaFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PixelDeltaFactory.jnew_0)
  (PixelDeltaFactory.jclinit)
  (define this (new PixelDeltaFactory% [jclass "PixelDeltaFactory"]))
  (PixelDeltaFactory.jinit_0 this)
  this)

(define (PixelDeltaFactory.jm_getInstance_4 _x _y _rgb1 _rgb2)
  (PixelDeltaFactory.jclinit)
    (let ([_point JR.null][_colorDelta JR.null][_pixelDelta JR.null])
      (let/ec jreturn
        (set! _point (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 _x _y))
        (set! _colorDelta (ColorDeltaFactory.jm_getInstance_2 _rgb1 _rgb2))
        (set! _pixelDelta (JR.send (PixelDeltaFactory.jstatic_cacheInterface) jm_get_1 (PixelDelta.jm_getKey_2 _point _colorDelta)))
        (when (JR.null? _pixelDelta)
            (begin
            (set! _pixelDelta (PixelDelta.jnew_2 _point _colorDelta))))
        (jreturn _pixelDelta))))

(define (PixelDeltaFactory.jinitializer)
    (let ([_logUtil JR.null][_commonStrings JR.null][_STATIC_BLOCK JR.null][_instance JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _STATIC_BLOCK "Static Block")
        (set! _instance "PixelDeltaFactory")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) _instance _STATIC_BLOCK _e)))])
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) _instance _STATIC_BLOCK)
            (set! PixelDeltaFactory.jcell_cacheInterface (CacheInterfaceFactory.jm_getInstance_2 (JR.get-field f_CACHE (CacheTypeFactory.jm_getInstance_0)) (JR.get-field f_THIRTY_MINUTES_TEN_THOUSAND_MAX (CachePolicyFactory.jm_getInstance_0))))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonStrings) _instance _STATIC_BLOCK)))))



