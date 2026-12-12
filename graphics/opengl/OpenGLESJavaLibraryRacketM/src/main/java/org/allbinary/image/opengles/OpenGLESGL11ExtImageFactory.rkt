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
;; package org.allbinary.image.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./OpenGLImageFactory.rkt")
(lazy-require ["./OpenGLESGL11ExtImage.rkt" (OpenGLESGL11ExtImage.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./OpenGLImageFactory.rkt"))

(define OpenGLESGL11ExtImageFactory%
  (class OpenGLImageFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESGL11ExtImageFactory")
    (define/override (jm_getInstance_3 _image _bitmapFactory _textureFactory)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLESGL11ExtImage.jnew_3 _image _bitmapFactory _textureFactory)))))))
(define (OpenGLESGL11ExtImageFactory.jclassValue) OpenGLESGL11ExtImageFactory%)
(JR.registerType "OpenGLESGL11ExtImageFactory" OpenGLESGL11ExtImageFactory%)

(JR.registerClass! OpenGLESGL11ExtImageFactory% OpenGLImageFactory% #f)

(define (OpenGLESGL11ExtImageFactory.jinit_0 this)
  (OpenGLImageFactory.jinit_0 this)
  (void))
(define (OpenGLESGL11ExtImageFactory.jnew_0)
  (JR.clinitChain OpenGLImageFactory%)
  (define this (new OpenGLESGL11ExtImageFactory% [jclass "OpenGLESGL11ExtImageFactory"]))
  (OpenGLESGL11ExtImageFactory.jinit_0 this)
  this)



