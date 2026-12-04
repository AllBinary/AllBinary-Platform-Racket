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

(define BasicArrayListResetablePool%
  (class AbstractArrayListPool%
    (super-new)
    (define/override (jm_clear_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_remove_1 _key)
    (let ([_size JR.null])
      (let/ec jreturn
        (set! _size (JR.className (get-field f_buffers this)))
        (if (> _size 0)
            (begin
            (jreturn (JR.className (get-field f_buffers this))))
            (begin
            (jreturn (JR.className (get-field f_cacheableInterfaceFactoryInterface this))))))))))
(define (BasicArrayListResetablePool.jclassValue) BasicArrayListResetablePool%)

(JR.registerClass! BasicArrayListResetablePool% AbstractArrayListPool% #f)

(define (BasicArrayListResetablePool.jinit_1 this _cacheableInterfaceFactoryInterface)
  (AbstractArrayListPool.jinit_1 this _cacheableInterfaceFactoryInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicArrayListResetablePool.jnew_1 _cacheableInterfaceFactoryInterface)
  (JR.clinitChain AbstractArrayListPool%)
  (define this (new BasicArrayListResetablePool% [jclass "BasicArrayListResetablePool"]))
  (BasicArrayListResetablePool.jinit_1 this _cacheableInterfaceFactoryInterface)
  this)



