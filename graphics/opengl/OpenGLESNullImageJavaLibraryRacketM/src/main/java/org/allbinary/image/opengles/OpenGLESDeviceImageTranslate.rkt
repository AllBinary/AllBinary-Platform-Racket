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
;; package org.allbinary.image.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./OpenGLESImageTranslate.rkt")
(provide (all-defined-out))
(provide (all-from-out "./OpenGLESImageTranslate.rkt"))

(define OpenGLESDeviceImageTranslate%
  (class OpenGLESImageTranslate%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESDeviceImageTranslate")
    (field [f_translateX 0.0])
    (field [f_translateY 0.0])
    (field [f_translateX2 0.0])
    (field [f_translateY2 0.0])
    (define/override (jm_translate_4 _gl _openGLESImage _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_imageProcessor _openGLESImage) jm_translate_3 _gl (JR.f32 (+ (JR.get-field f_translateX this) (JR.f32 (* (JR.get-field f_scaleX (JR.get-field f_openGLESImageProperties _openGLESImage)) _x)))) (JR.f32 (+ (JR.get-field f_translateY this) (JR.f32 (* (JR.get-field f_scaleY (JR.get-field f_openGLESImageProperties _openGLESImage)) _y))))))))
    (define/override (jm_translate2_2 _gl _openGLESImage)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_imageProcessor _openGLESImage) jm_translate_3 _gl (JR.get-field f_translateX2 this) (JR.get-field f_translateY2 this)))))))
(define (OpenGLESDeviceImageTranslate.jclassValue) OpenGLESDeviceImageTranslate%)
(JR.registerType "OpenGLESDeviceImageTranslate" OpenGLESDeviceImageTranslate%)

(JR.registerClass! OpenGLESDeviceImageTranslate% OpenGLESImageTranslate% #f)

(define (OpenGLESDeviceImageTranslate.jinit_0 this)
  (OpenGLESImageTranslate.jinit_0 this)
    (set-field! f_translateX this (JR.f32 0.0))
    (set-field! f_translateY this (JR.f32 0.0))
    (set-field! f_translateX2 this (JR.f32 0.0))
    (set-field! f_translateY2 this (JR.f32 0.0))
  (void))
(define (OpenGLESDeviceImageTranslate.jnew_0)
  (JR.clinitChain OpenGLESImageTranslate%)
  (define this (new OpenGLESDeviceImageTranslate% [jclass "OpenGLESDeviceImageTranslate"]))
  (OpenGLESDeviceImageTranslate.jinit_0 this)
  this)



