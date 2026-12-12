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
  "./OpenGLESImage.rkt")
(lazy-require ["../../../../javax/microedition/khronos/opengles/GL10.rkt" (GL10.jstatic_GL_TEXTURE_2D)])
(lazy-require ["../../../../javax/microedition/khronos/opengles/GL11Ext.rkt" (GL11Ext.jstatic_GL_TEXTURE_CROP_RECT_OES)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLLogUtil.rkt" (OpenGLLogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./OpenGLESImage.rkt"))

;Many devices don't support this even though it is supposed to
(define OpenGLESGL11ExtImage%
  (class OpenGLESImage%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESGL11ExtImage")
    (inherit/super jm_initTexture_1)
    (field [f_logUtil JR.null])
    (field [f_a 0])
    (field [f_rectangle JR.null])
    (define/public (jm_onDisplayChangeEvent_1 _displayChangeEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onResize" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "onResize")
            (JR.set-field! f_a this (JR.i32 (- (JR.send (DisplayInfoSingleton.jm_getInstance_0) jm_getLastHeight_0) (JR.send this jm_getHeight_0))))))))
    (define/override (jm_set_1 _gl)
    (let ([_gl11 JR.null])
      (let/ec jreturn
        (JR.send this jm_onDisplayChangeEvent_1 (JR.get-field f_displayChangeEvent (DisplayInfoSingleton.jm_getInstance_0)))
        (set! _gl11 _gl)
        (when (super jm_initTexture_1 _gl11)
            (begin
            (JR.send (JR.get-field f_textureFactory this) jm_load_6 _gl11 (GL10.jstatic_GL_TEXTURE_2D) 0 this 0 #t)
            (JR.send _gl11 jm_glTexParameteriv_4 (GL10.jstatic_GL_TEXTURE_2D) (GL11Ext.jstatic_GL_TEXTURE_CROP_RECT_OES) (JR.get-field f_rectangle this) 0)
            (JR.send _gl11 jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (JR.send (OpenGLLogUtil.jm_getInstance_0) jm_logError_2 _gl11 this))))))
    (define/override (jm_draw_4 _gl _x _y _z)
    (let ([_gl11Ext JR.null])
      (let/ec jreturn
        (JR.send _gl jm_glEnable_1 (GL10.jstatic_GL_TEXTURE_2D))
        (JR.send _gl jm_glBindTexture_2 (GL10.jstatic_GL_TEXTURE_2D) (JR.get-field f_textureID (JR.get-field f_openGLESImageProperties this)))
        (set! _gl11Ext _gl)
        (JR.send _gl11Ext jm_glDrawTexfOES_5 (JR.toDouble _x) (JR.toDouble (JR.i32 (- (JR.get-field f_a this) _y))) (JR.toDouble _z) (JR.toDouble (JR.send this jm_getWidth_0)) (JR.toDouble (JR.send this jm_getHeight_0)))
        (JR.send _gl jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D)))))))
(define (OpenGLESGL11ExtImage.jclassValue) OpenGLESGL11ExtImage%)
(JR.registerType "OpenGLESGL11ExtImage" OpenGLESGL11ExtImage%)

(JR.registerClass! OpenGLESGL11ExtImage% OpenGLESImage% #f)

(define (OpenGLESGL11ExtImage.jinit_3 this _image _bitmapFactory _textureFactory)
  (OpenGLESImage.jinit_3 this _image _bitmapFactory _textureFactory)
    (JR.set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_onDisplayChangeEvent_1 (JR.get-field f_displayChangeEvent (DisplayInfoSingleton.jm_getInstance_0)))
        (JR.set-field! f_rectangle this (JR.typedArray #\I (vector 0 (JR.send this jm_getHeight_0) (JR.send this jm_getWidth_0) (JR.i32 (- (JR.send this jm_getHeight_0)))))))))
(define (OpenGLESGL11ExtImage.jnew_3 _image _bitmapFactory _textureFactory)
  (JR.clinitChain OpenGLESImage%)
  (define this (new OpenGLESGL11ExtImage% [jclass "OpenGLESGL11ExtImage"]))
  (OpenGLESGL11ExtImage.jinit_3 this _image _bitmapFactory _textureFactory)
  this)



