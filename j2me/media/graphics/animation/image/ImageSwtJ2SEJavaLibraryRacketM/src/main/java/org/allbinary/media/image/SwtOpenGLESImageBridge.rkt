#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; Shares image operations between the SWT and OpenGL implementations. 
(define SwtOpenGLESImageBridge%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.SwtOpenGLESImageBridge")))
(define (SwtOpenGLESImageBridge.jclassValue) SwtOpenGLESImageBridge%)
(JR.registerType "SwtOpenGLESImageBridge" SwtOpenGLESImageBridge%)

(define (SwtOpenGLESImageBridge.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (SwtOpenGLESImageBridge.jnew_0)
  (define this (new SwtOpenGLESImageBridge% [jclass "SwtOpenGLESImageBridge"]))
  (SwtOpenGLESImageBridge.jinit_0 this)
  this)

(define (SwtOpenGLESImageBridge.jm_addImage_2 _util _image)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send _util jm_addImage_1 _image)))))

(define (SwtOpenGLESImageBridge.jm_isCustomScaling_2 _util _image)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send _util jm_isCustomScaling_1 _image)))))

(define (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _image)
    (let ()
      (let/ec jreturn
        (jreturn _image))))

(define (SwtOpenGLESImageBridge.jm_getBitmapImage_1 _image)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_openGLBitmap _image) jm_getImage_0)))))

(define (SwtOpenGLESImageBridge.jm_asImage_1 _image)
    (let ()
      (let/ec jreturn
        (jreturn _image))))



