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

(define AllMotionRectanglesResultsCacheSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.AllMotionRectanglesResultsCacheSingleton")
    (field [f_logUtil JR.null])))
(define (AllMotionRectanglesResultsCacheSingleton.jclassValue) AllMotionRectanglesResultsCacheSingleton%)
(JR.registerType "AllMotionRectanglesResultsCacheSingleton" AllMotionRectanglesResultsCacheSingleton%)

(define AllMotionRectanglesResultsCacheSingleton.jclinit_done #f)
(define (AllMotionRectanglesResultsCacheSingleton.jclinit)
  (unless AllMotionRectanglesResultsCacheSingleton.jclinit_done
    (set! AllMotionRectanglesResultsCacheSingleton.jclinit_done #t)
    (AllMotionRectanglesResultsCacheSingleton.jinitializer)))

(JR.registerClass! AllMotionRectanglesResultsCacheSingleton% #f AllMotionRectanglesResultsCacheSingleton.jclinit)

(define AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface 'jnone)
(define (AllMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface)
  (AllMotionRectanglesResultsCacheSingleton.jclinit)
  (when (eq? AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface 'jnone) (set! AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface JR.null))
  AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface)
(define (AllMotionRectanglesResultsCacheSingleton.jsetstatic_cacheInterface value)
  (AllMotionRectanglesResultsCacheSingleton.jclinit) (set! AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface value))

(define (AllMotionRectanglesResultsCacheSingleton.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AllMotionRectanglesResultsCacheSingleton.jnew_0)
  (AllMotionRectanglesResultsCacheSingleton.jclinit)
  (define this (new AllMotionRectanglesResultsCacheSingleton% [jclass "AllMotionRectanglesResultsCacheSingleton"]))
  (AllMotionRectanglesResultsCacheSingleton.jinit_0 this)
  this)

(define (AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0)
  (AllMotionRectanglesResultsCacheSingleton.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (AllMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface)))))

(define (AllMotionRectanglesResultsCacheSingleton.jinitializer)
    (let ([_logUtil JR.null][_commonStrings JR.null][_STATIC_BLOCK JR.null][_instance JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _STATIC_BLOCK "Static Block")
        (set! _instance "MotionRectanglesResultsCacheSingleton")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) _instance _STATIC_BLOCK _e)))])
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) _instance _STATIC_BLOCK)
            (set! AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface (CacheInterfaceFactory.jm_getInstance_2 (JR.get-field f_CACHE (CacheTypeFactory.jm_getInstance_0)) (JR.get-field f_ONE_MINUTE_FIVE_MAX (CachePolicyFactory.jm_getInstance_0))))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonStrings) _instance _STATIC_BLOCK)))))



