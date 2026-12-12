#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../javax/sound/sampled/Control.rkt")
(provide (all-defined-out))

(define NullJ2SEControl%
  (class Control%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.NullJ2SEControl")))
(define (NullJ2SEControl.jclassValue) NullJ2SEControl%)
(JR.registerType "NullJ2SEControl" NullJ2SEControl%)

(define (NullJ2SEControl.jinit_1 this _type)
  (JR.superInit this 'jsuper_1 _type)
    (let ()
      (let/ec jreturn
        (void))))
(define (NullJ2SEControl.jnew_1 _type)
  (define this (new NullJ2SEControl% [jclass "NullJ2SEControl"]))
  (NullJ2SEControl.jinit_1 this _type)
  this)



