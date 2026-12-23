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
;; package org.allbinary.graphics.color

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/Color.rkt")
(provide (all-defined-out))

(define ColorUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.color.ColorUtil")
    (define/public (jm_isGreyishOrWhiteLike_1 _color)
    (let ()
      (let/ec jreturn
        (when (or (or (> (abs (JR.i32 (- (JR.send _color jm_getRed_0) (JR.send _color jm_getGreen_0)))) 20) (> (abs (JR.i32 (- (JR.send _color jm_getRed_0) (JR.send _color jm_getBlue_0)))) 20)) (> (abs (JR.i32 (- (JR.send _color jm_getGreen_0) (JR.send _color jm_getBlue_0)))) 20))
            (begin
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_isDark_1 _color)
    (let ()
      (let/ec jreturn
        (when (and (and (< (JR.send _color jm_getRed_0) #x77) (< (JR.send _color jm_getRed_0) #x77)) (< (JR.send _color jm_getRed_0) #x77))
            (begin
            (jreturn #t)))
        (jreturn #f))))))
(define (ColorUtil.jclassValue) ColorUtil%)
(JR.registerType "ColorUtil" ColorUtil%)

(define ColorUtil.jcell_instance 'jnone)
(define (ColorUtil.jstatic_instance)
  (when (eq? ColorUtil.jcell_instance 'jnone) (set! ColorUtil.jcell_instance (ColorUtil.jnew_0)))
  ColorUtil.jcell_instance)
(define (ColorUtil.jsetstatic_instance value) (set! ColorUtil.jcell_instance value))

(define (ColorUtil.jinit_0 this)
  (void))
(define (ColorUtil.jnew_0)
  (define this (new ColorUtil% [jclass "ColorUtil"]))
  (ColorUtil.jinit_0 this)
  this)

(define (ColorUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ColorUtil.jstatic_instance)))))



