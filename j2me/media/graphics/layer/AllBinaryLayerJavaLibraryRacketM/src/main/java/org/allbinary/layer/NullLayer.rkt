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
;; package org.allbinary.layer

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./Layer.rkt")
(provide (all-defined-out))
(provide (all-from-out "./Layer.rkt"))

(define NullLayer%
  (class Layer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.NullLayer")
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (NullLayer.jclassValue) NullLayer%)
(JR.registerType "NullLayer" NullLayer%)

(JR.registerClass! NullLayer% Layer% #f)

(define NullLayer.jcell_instance 'jnone)
(define (NullLayer.jstatic_instance)
  (JR.clinitChain Layer%)
  (when (eq? NullLayer.jcell_instance 'jnone) (set! NullLayer.jcell_instance (NullLayer.jnew_0)))
  NullLayer.jcell_instance)
(define (NullLayer.jsetstatic_instance value)
  (JR.clinitChain Layer%) (set! NullLayer.jcell_instance value))

(define (NullLayer.jinit_0 this)
  (Layer.jinit_2 this 0 0)
    (let ()
      (let/ec jreturn
        (void))))
(define (NullLayer.jnew_0)
  (JR.clinitChain Layer%)
  (define this (new NullLayer% [jclass "NullLayer"]))
  (NullLayer.jinit_0 this)
  this)

(define (NullLayer.jm_getInstance_0)
  (JR.clinitChain Layer%)
    (let ()
      (let/ec jreturn
        (jreturn (NullLayer.jstatic_instance)))))



