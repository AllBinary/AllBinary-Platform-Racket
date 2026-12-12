#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./GameRunnable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GameRunnable.rkt"))

(define NullWaitGameRunnable%
  (class GameRunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.NullWaitGameRunnable")))
(define (NullWaitGameRunnable.jclassValue) NullWaitGameRunnable%)
(JR.registerType "NullWaitGameRunnable" NullWaitGameRunnable%)

(JR.registerClass! NullWaitGameRunnable% GameRunnable% #f)

(define NullWaitGameRunnable.jcell_instance 'jnone)
(define (NullWaitGameRunnable.jstatic_instance)
  (JR.clinitChain GameRunnable%)
  (when (eq? NullWaitGameRunnable.jcell_instance 'jnone) (set! NullWaitGameRunnable.jcell_instance (NullWaitGameRunnable.jnew_0)))
  NullWaitGameRunnable.jcell_instance)
(define (NullWaitGameRunnable.jsetstatic_instance value)
  (JR.clinitChain GameRunnable%) (set! NullWaitGameRunnable.jcell_instance value))

(define (NullWaitGameRunnable.jinit_0 this)
  (GameRunnable.jinit_0 this)
  (void))
(define (NullWaitGameRunnable.jnew_0)
  (JR.clinitChain GameRunnable%)
  (define this (new NullWaitGameRunnable% [jclass "NullWaitGameRunnable"]))
  (NullWaitGameRunnable.jinit_0 this)
  this)

(define (NullWaitGameRunnable.jm_getInstance_0)
  (JR.clinitChain GameRunnable%)
    (let ()
      (let/ec jreturn
        (jreturn (NullWaitGameRunnable.jstatic_instance)))))



