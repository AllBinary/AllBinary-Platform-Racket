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
;; package org.allbinary.media.image.comparison.motion

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CacheInterfaceFactory.rkt" (CacheInterfaceFactory.jm_getInstance_2)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CachePolicyFactory.rkt" (CachePolicyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/cache/CacheTypeFactory.rkt" (CacheTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ConsolidatedMotionRectanglesResultsCacheSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton")
    (field [f_logUtil JR.null])))
(define (ConsolidatedMotionRectanglesResultsCacheSingleton.jclassValue) ConsolidatedMotionRectanglesResultsCacheSingleton%)
(JR.registerType "ConsolidatedMotionRectanglesResultsCacheSingleton" ConsolidatedMotionRectanglesResultsCacheSingleton%)

(define ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit_done #f)
(define (ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit)
  (unless ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit_done
    (set! ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit_done #t)
    (ConsolidatedMotionRectanglesResultsCacheSingleton.jinitializer)))

(JR.registerClass! ConsolidatedMotionRectanglesResultsCacheSingleton% #f ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit)

(define ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface 'jnone)
(define (ConsolidatedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface)
  (ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit)
  (when (eq? ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface 'jnone) (set! ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface JR.null))
  ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface)
(define (ConsolidatedMotionRectanglesResultsCacheSingleton.jsetstatic_cacheInterface value)
  (ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit) (set! ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface value))

(define (ConsolidatedMotionRectanglesResultsCacheSingleton.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ConsolidatedMotionRectanglesResultsCacheSingleton.jnew_0)
  (ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit)
  (define this (new ConsolidatedMotionRectanglesResultsCacheSingleton% [jclass "ConsolidatedMotionRectanglesResultsCacheSingleton"]))
  (ConsolidatedMotionRectanglesResultsCacheSingleton.jinit_0 this)
  this)

(define (ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0)
  (ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (ConsolidatedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface)))))

(define (ConsolidatedMotionRectanglesResultsCacheSingleton.jinitializer)
    (let ([_logUtil JR.null][_commonStrings JR.null][_STATIC_BLOCK JR.null][_instance JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _STATIC_BLOCK "Static Block")
        (set! _instance "MotionRectanglesResultsCacheSingleton")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) _instance _STATIC_BLOCK _e)))])
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) _instance _STATIC_BLOCK)
            (set! ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface (CacheInterfaceFactory.jm_getInstance_2 (JR.get-field f_CACHE (CacheTypeFactory.jm_getInstance_0)) (JR.get-field f_ONE_MINUTE_FIVE_MAX (CachePolicyFactory.jm_getInstance_0))))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonStrings) _instance _STATIC_BLOCK)))))



