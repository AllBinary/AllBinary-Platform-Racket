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
(lazy-require ["./OpenGLESGL10Image.rkt" (OpenGLESGL10Image.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./OpenGLImageFactory.rkt"))

(define OpenGLESGL10ImageFactory%
  (class OpenGLImageFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESGL10ImageFactory")
    (define/override (jm_getInstance_3 _image _bitmapFactory _textureFactory)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLESGL10Image.jnew_3 _image _bitmapFactory _textureFactory)))))))
(define (OpenGLESGL10ImageFactory.jclassValue) OpenGLESGL10ImageFactory%)
(JR.registerType "OpenGLESGL10ImageFactory" OpenGLESGL10ImageFactory%)

(JR.registerClass! OpenGLESGL10ImageFactory% OpenGLImageFactory% #f)

(define (OpenGLESGL10ImageFactory.jinit_0 this)
  (OpenGLImageFactory.jinit_0 this)
  (void))
(define (OpenGLESGL10ImageFactory.jnew_0)
  (JR.clinitChain OpenGLImageFactory%)
  (define this (new OpenGLESGL10ImageFactory% [jclass "OpenGLESGL10ImageFactory"]))
  (OpenGLESGL10ImageFactory.jinit_0 this)
  this)



