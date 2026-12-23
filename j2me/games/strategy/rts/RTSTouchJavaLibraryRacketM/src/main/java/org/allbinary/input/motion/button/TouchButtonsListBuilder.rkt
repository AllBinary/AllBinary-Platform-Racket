#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2007 AllBinary 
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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BaseTouchInput.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseTouchInput.rkt"))

(define TouchButtonsListBuilder%
  (class BaseTouchInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonsListBuilder")
    (field [f_baseTouchInputList JR.null])
    (define/public (jm_addList_1 _list)
    (let ([_size JR.null][_baseTouchInput JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_baseTouchInputList this) jm_size_0))
        (set! _baseTouchInput JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _baseTouchInput (JR.send (JR.get-field f_baseTouchInputList this) jm_get_1 _index))
            (JR.send _list jm_addAllList_1 (JR.send _baseTouchInput jm_getList_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_add_1 _baseTouchInput)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_baseTouchInputList this) jm_add_1 _baseTouchInput))))))
(define (TouchButtonsListBuilder.jclassValue) TouchButtonsListBuilder%)
(JR.registerType "TouchButtonsListBuilder" TouchButtonsListBuilder%)

(JR.registerClass! TouchButtonsListBuilder% BaseTouchInput% #f)

(define (TouchButtonsListBuilder.jinit_0 this)
  (BaseTouchInput.jinit_0 this)
    (set-field! f_baseTouchInputList this (BasicArrayListD.jnew_0))
  (void))
(define (TouchButtonsListBuilder.jnew_0)
  (JR.clinitChain BaseTouchInput%)
  (define this (new TouchButtonsListBuilder% [jclass "TouchButtonsListBuilder"]))
  (TouchButtonsListBuilder.jinit_0 this)
  this)



