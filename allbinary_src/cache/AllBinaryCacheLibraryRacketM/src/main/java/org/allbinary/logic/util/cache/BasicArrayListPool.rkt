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
  "./AbstractArrayListPool.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AbstractArrayListPool.rkt"))

(define BasicArrayListPool%
  (class AbstractArrayListPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.BasicArrayListPool")
    (define/override (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_buffers this) jm_clear_0))))
    (define/override (jm_remove_1 _key)
    (let ([_size JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_buffers this) jm_size_0))
        (if (> _size 0)
            (begin
            (jreturn (JR.send (JR.get-field f_buffers this) jm_removeAt_1 (JR.i32 (- _size 1)))))
            (begin
            (jreturn (JR.send (JR.get-field f_cacheableInterfaceFactoryInterface this) jm_getInstance_1 _key)))))))
    (define/public (jm_addAll_1 _usedList)
    (let ([_anyType JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.send _usedList jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _anyType (vector-ref (JR.get-field f_objectArray _usedList) _index))
            (JR.send this jm_add_1 _anyType)) (jloop)))))
        (JR.send _usedList jm_clear_0))))
    (define/public (jm_releaseUsedBackToPool_1 _usedList)
    (let ([_list JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.send _usedList jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _list (vector-ref (JR.get-field f_objectArray _usedList) _index))
            (when (= (JR.send _list jm_size_0) 0)
                (begin
                (JR.send _usedList jm_removeAt_1 _index)
                (JR.send this jm_add_1 _list)))) (jloop))))))))))
(define (BasicArrayListPool.jclassValue) BasicArrayListPool%)
(JR.registerType "BasicArrayListPool" BasicArrayListPool%)

(JR.registerClass! BasicArrayListPool% AbstractArrayListPool% #f)

(define (BasicArrayListPool.jinit_1 this _cacheableInterfaceFactoryInterface)
  (AbstractArrayListPool.jinit_1 this _cacheableInterfaceFactoryInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicArrayListPool.jnew_1 _cacheableInterfaceFactoryInterface)
  (JR.clinitChain AbstractArrayListPool%)
  (define this (new BasicArrayListPool% [jclass "BasicArrayListPool"]))
  (BasicArrayListPool.jinit_1 this _cacheableInterfaceFactoryInterface)
  this)



