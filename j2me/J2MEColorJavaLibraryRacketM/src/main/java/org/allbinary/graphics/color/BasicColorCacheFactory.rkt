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
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define BasicColorCacheFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.color.BasicColorCacheFactory")
    (field [f_hashtable JR.null])
    (define/public (jm_add_1 _basicDefaultColor)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashtable this) jm_put_2 (JR.valueCall _basicDefaultColor 'jm_intValue_0) _basicDefaultColor))))
    (define/public (jm_getAndOrCreate_1 _integer)
    (let ([_basicColor JR.null])
      (let/ec jreturn
        (set! _basicColor (JR.send (JR.get-field f_hashtable this) jm_get_1 _integer))
        (when (JR.null? _basicColor)
            (begin
            (set! _basicColor (JR.send (BasicColorFactory.jm_getInstance_0) jm_createInstance_1 (JR.i32 (JR.toIntegral _integer))))
            (JR.send (JR.get-field f_hashtable this) jm_put_2 _integer _basicColor)))
        (jreturn _basicColor))))))
(define (BasicColorCacheFactory.jclassValue) BasicColorCacheFactory%)
(JR.registerType "BasicColorCacheFactory" BasicColorCacheFactory%)

(define BasicColorCacheFactory.jcell_instance 'jnone)
(define (BasicColorCacheFactory.jstatic_instance)
  (when (eq? BasicColorCacheFactory.jcell_instance 'jnone) (set! BasicColorCacheFactory.jcell_instance (BasicColorCacheFactory.jnew_0)))
  BasicColorCacheFactory.jcell_instance)
(define (BasicColorCacheFactory.jsetstatic_instance value) (set! BasicColorCacheFactory.jcell_instance value))

(define (BasicColorCacheFactory.jinit_0 this)
    (JR.set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicColorCacheFactory.jnew_0)
  (define this (new BasicColorCacheFactory% [jclass "BasicColorCacheFactory"]))
  (BasicColorCacheFactory.jinit_0 this)
  this)

(define (BasicColorCacheFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicColorCacheFactory.jstatic_instance)))))



