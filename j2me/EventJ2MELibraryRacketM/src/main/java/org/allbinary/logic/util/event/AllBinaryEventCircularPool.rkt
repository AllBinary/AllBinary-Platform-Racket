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
;; package org.allbinary.logic.util.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/cache/BaseCircularPool.rkt")
(lazy-require ["../../../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/cache/BaseCircularPool.rkt"))

(define AllBinaryEventCircularPool%
  (class BaseCircularPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.event.AllBinaryEventCircularPool")
    (define/public (jm_initAllBinaryEventCircularPool_1 _allBinaryEventObjectFactoryInterface)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_circularIndexUtil this) jm_setIndex_1 0)
        (set! _size (JR.send (JR.get-field f_circularIndexUtil this) jm_getSize_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_OBJECT_ARRAY this) _index (JR.send _allBinaryEventObjectFactoryInterface jm_getInstance_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (AllBinaryEventCircularPool.jclassValue) AllBinaryEventCircularPool%)
(JR.registerType "AllBinaryEventCircularPool" AllBinaryEventCircularPool%)

(JR.registerClass! AllBinaryEventCircularPool% BaseCircularPool% #f)

(define (AllBinaryEventCircularPool.jinit_1 this _max)
  (BaseCircularPool.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_OBJECT_ARRAY this (JR.newArray JR.null _max))
        (JR.set-field! f_circularIndexUtil this (CircularIndexUtil.jm_createInstance_1 _max)))))
(define (AllBinaryEventCircularPool.jnew_1 _max)
  (JR.clinitChain BaseCircularPool%)
  (define this (new AllBinaryEventCircularPool% [jclass "AllBinaryEventCircularPool"]))
  (AllBinaryEventCircularPool.jinit_1 this _max)
  this)



