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
;; package org.allbinary.image.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./OpenGLESImageProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./OpenGLESImageProcessor.rkt"))

(define ModifierOpenGLESImageProcessor%
  (class OpenGLESImageProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.ModifierOpenGLESImageProcessor")
    (define/override (jm_colorMask_5 _gl _red _green _blue _alpha)
    (let ()
      (let/ec jreturn
        (JR.send _gl jm_glColor4f_4 _red _green _blue _alpha))))))
(define (ModifierOpenGLESImageProcessor.jclassValue) ModifierOpenGLESImageProcessor%)
(JR.registerType "ModifierOpenGLESImageProcessor" ModifierOpenGLESImageProcessor%)

(JR.registerClass! ModifierOpenGLESImageProcessor% OpenGLESImageProcessor% #f)

(define ModifierOpenGLESImageProcessor.jcell_instanceC 'jnone)
(define (ModifierOpenGLESImageProcessor.jstatic_instanceC)
  (JR.clinitChain OpenGLESImageProcessor%)
  (when (eq? ModifierOpenGLESImageProcessor.jcell_instanceC 'jnone) (set! ModifierOpenGLESImageProcessor.jcell_instanceC (ModifierOpenGLESImageProcessor.jnew_0)))
  ModifierOpenGLESImageProcessor.jcell_instanceC)
(define (ModifierOpenGLESImageProcessor.jsetstatic_instanceC value)
  (JR.clinitChain OpenGLESImageProcessor%) (set! ModifierOpenGLESImageProcessor.jcell_instanceC value))

(define (ModifierOpenGLESImageProcessor.jinit_0 this)
  (OpenGLESImageProcessor.jinit_0 this)
  (void))
(define (ModifierOpenGLESImageProcessor.jnew_0)
  (JR.clinitChain OpenGLESImageProcessor%)
  (define this (new ModifierOpenGLESImageProcessor% [jclass "ModifierOpenGLESImageProcessor"]))
  (ModifierOpenGLESImageProcessor.jinit_0 this)
  this)

(define (ModifierOpenGLESImageProcessor.jm_getInstance_0)
  (JR.clinitChain OpenGLESImageProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (ModifierOpenGLESImageProcessor.jstatic_instanceC)))))



