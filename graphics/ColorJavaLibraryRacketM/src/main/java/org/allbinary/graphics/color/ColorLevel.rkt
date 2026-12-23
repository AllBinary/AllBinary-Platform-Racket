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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ColorLevel%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.color.ColorLevel")))
(define (ColorLevel.jclassValue) ColorLevel%)
(JR.registerType "ColorLevel" ColorLevel%)

(define ColorLevel.jcell_COLOR_MASK 'jnone)
(define (ColorLevel.jstatic_COLOR_MASK)
  (when (eq? ColorLevel.jcell_COLOR_MASK 'jnone) (set! ColorLevel.jcell_COLOR_MASK #x00FFFFFF))
  ColorLevel.jcell_COLOR_MASK)
(define (ColorLevel.jsetstatic_COLOR_MASK value) (set! ColorLevel.jcell_COLOR_MASK value))

(define ColorLevel.jcell_MIN 'jnone)
(define (ColorLevel.jstatic_MIN)
  (when (eq? ColorLevel.jcell_MIN 'jnone) (set! ColorLevel.jcell_MIN #x44))
  ColorLevel.jcell_MIN)
(define (ColorLevel.jsetstatic_MIN value) (set! ColorLevel.jcell_MIN value))

(define ColorLevel.jcell_AVG 'jnone)
(define (ColorLevel.jstatic_AVG)
  (when (eq? ColorLevel.jcell_AVG 'jnone) (set! ColorLevel.jcell_AVG #x77))
  ColorLevel.jcell_AVG)
(define (ColorLevel.jsetstatic_AVG value) (set! ColorLevel.jcell_AVG value))

(define ColorLevel.jcell_LIGHT 'jnone)
(define (ColorLevel.jstatic_LIGHT)
  (when (eq? ColorLevel.jcell_LIGHT 'jnone) (set! ColorLevel.jcell_LIGHT #xAA))
  ColorLevel.jcell_LIGHT)
(define (ColorLevel.jsetstatic_LIGHT value) (set! ColorLevel.jcell_LIGHT value))

(define ColorLevel.jcell_HIGH 'jnone)
(define (ColorLevel.jstatic_HIGH)
  (when (eq? ColorLevel.jcell_HIGH 'jnone) (set! ColorLevel.jcell_HIGH #xEE))
  ColorLevel.jcell_HIGH)
(define (ColorLevel.jsetstatic_HIGH value) (set! ColorLevel.jcell_HIGH value))

(define (ColorLevel.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ColorLevel.jnew_0)
  (define this (new ColorLevel% [jclass "ColorLevel"]))
  (ColorLevel.jinit_0 this)
  this)



