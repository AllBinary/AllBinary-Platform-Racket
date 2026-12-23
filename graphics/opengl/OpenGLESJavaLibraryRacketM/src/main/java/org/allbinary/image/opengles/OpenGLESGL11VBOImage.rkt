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
  "../../../../java/nio/ByteBuffer.rkt"
  "../../../../java/nio/ByteOrder.rkt"
  "../../../../java/nio/FloatBuffer.rkt"
  "./OpenGLESImage.rkt")
(lazy-require ["../../../../javax/microedition/khronos/opengles/GL10.rkt" (GL10.jstatic_GL_FLOAT GL10.jstatic_GL_TRIANGLE_STRIP GL10.jstatic_GL_VERTEX_ARRAY GL10.jstatic_GL_TEXTURE_COORD_ARRAY GL10.jstatic_GL_TEXTURE_2D)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLLogUtil.rkt" (OpenGLLogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/opengles/GLUtil.rkt" (GLUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./OpenGLESImage.rkt"))

;This is not actually VBO impl
(define OpenGLESGL11VBOImage%
  (class OpenGLESImage%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESGL11VBOImage")
    (inherit/super jm_initTexture_1)
    (field [f_glUtil JR.null])
    (field [f_textureVertexFloatBuffer JR.null])
    (field [f_regionRectangleFloatArray JR.null])
    (field [f_regionRectangleVertexFloatBuffer JR.null])
    (field [f_regionTextureRectangleFloatArray JR.null])
    (field [f_regionTextureVertexFloatBuffer JR.null])
    (define/public (jm_initVertices_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.f32 0.0))
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.f32 1.0))
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.f32 1.0))
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.f32 1.0))
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.f32 0.0))
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.f32 0.0))
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.f32 1.0))
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.f32 0.0))
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_rewind_0))))
    (define/override (jm_set_1 _gl)
    (let ([_gl10 JR.null])
      (let/ec jreturn
        (set! _gl10 _gl)
        (when (super jm_initTexture_1 _gl10)
            (begin
            (JR.send (JR.get-field f_textureFactory this) jm_load_6 _gl10 (GL10.jstatic_GL_TEXTURE_2D) 0 this 0 #t)
            (JR.send _gl10 jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (JR.send (OpenGLLogUtil.jm_getInstance_0) jm_logError_2 _gl10 this))))))
    (define/override (jm_drawRegion_9 _gl _viewHeight _x_src _y_src _width _height _x _y _z)
    (let ()
      (let/ec jreturn
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 0 (JR.f32 _x))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 7 (JR.f32 (JR.i32 (- _viewHeight _y))))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 1 (JR.f32 (- (vector-ref (JR.get-field f_regionRectangleFloatArray this) 7) _height)))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 3 (JR.f32 (+ (JR.f32 _x) _width)))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 4 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 1))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 6 (JR.f32 _x))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 9 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 3))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 10 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 7))
        (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 0 (JR.f32 (JR.fdiv _x_src (JR.f32 (JR.send this jm_getWidth_0)))))
        (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 1 (JR.f32 (JR.fdiv (JR.f32 (+ _y_src _height)) (JR.f32 (JR.send this jm_getHeight_0)))))
        (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 2 (JR.f32 (JR.fdiv (JR.f32 (+ _x_src _width)) (JR.f32 (JR.send this jm_getWidth_0)))))
        (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 3 (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 1))
        (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 4 (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 0))
        (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 5 (JR.f32 (JR.fdiv _y_src (JR.f32 (JR.send this jm_getHeight_0)))))
        (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 6 (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 2))
        (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 7 (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 5))
        (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_regionRectangleVertexFloatBuffer this) 0)
        (JR.send _gl jm_glVertexPointer_4 3 (GL10.jstatic_GL_FLOAT) 0 (JR.get-field f_regionRectangleVertexFloatBuffer this))
        (JR.send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
        (JR.send _gl jm_glEnable_1 (GL10.jstatic_GL_TEXTURE_2D))
        (JR.send _gl jm_glBindTexture_2 (GL10.jstatic_GL_TEXTURE_2D) (JR.get-field f_textureID (JR.get-field f_openGLESImageProperties this)))
        (JR.send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_regionTextureVertexFloatBuffer this) 0)
        (JR.send _gl jm_glTexCoordPointer_4 2 (GL10.jstatic_GL_FLOAT) 0 (JR.get-field f_regionTextureVertexFloatBuffer this))
        (JR.send _gl jm_glDrawArrays_3 (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
        (JR.send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
        (JR.send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (JR.send _gl jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D)))))
    (define/override (jm_draw_4 _gl _x _y _z)
    (let ()
      (let/ec jreturn
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 0 (JR.f32 _x))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 7 (JR.f32 (JR.i32 (- (JR.send (DisplayInfoSingleton.jm_getInstance_0) jm_getLastHeight_0) _y))))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 1 (JR.f32 (- (vector-ref (JR.get-field f_regionRectangleFloatArray this) 7) (JR.f32 (JR.send this jm_getHeight_0)))))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 3 (JR.f32 (JR.i32 (+ _x (JR.send this jm_getWidth_0)))))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 4 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 1))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 6 (JR.f32 _x))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 9 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 3))
        (vector-set! (JR.get-field f_regionRectangleFloatArray this) 10 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 7))
        (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_regionRectangleVertexFloatBuffer this) 0)
        (JR.send _gl jm_glVertexPointer_4 3 (GL10.jstatic_GL_FLOAT) 0 (JR.get-field f_regionRectangleVertexFloatBuffer this))
        (JR.send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
        (JR.send _gl jm_glEnable_1 (GL10.jstatic_GL_TEXTURE_2D))
        (JR.send _gl jm_glBindTexture_2 (GL10.jstatic_GL_TEXTURE_2D) (JR.get-field f_textureID (JR.get-field f_openGLESImageProperties this)))
        (JR.send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_textureVertexFloatBuffer this) 0)
        (JR.send _gl jm_glTexCoordPointer_4 2 (GL10.jstatic_GL_FLOAT) 0 (JR.get-field f_textureVertexFloatBuffer this))
        (JR.send _gl jm_glDrawArrays_3 (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
        (JR.send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
        (JR.send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (JR.send _gl jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D)))))))
(define (OpenGLESGL11VBOImage.jclassValue) OpenGLESGL11VBOImage%)
(JR.registerType "OpenGLESGL11VBOImage" OpenGLESGL11VBOImage%)

(JR.registerClass! OpenGLESGL11VBOImage% OpenGLESImage% #f)

(define (OpenGLESGL11VBOImage.jinit_3 this _image _bitmapFactory _textureFactory)
  (OpenGLESImage.jinit_3 this _image _bitmapFactory _textureFactory)
    (set-field! f_glUtil this (GLUtil.jm_getInstance_0))
    (set-field! f_textureVertexFloatBuffer this (JR.send (JR.send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0))
    (set-field! f_regionRectangleFloatArray this (JR.typedArray #\F (vector (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0))))
    (set-field! f_regionRectangleVertexFloatBuffer this (JR.send (JR.send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 3))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0))
    (set-field! f_regionTextureRectangleFloatArray this (JR.newTypedArray #\F 0.0 8))
    (set-field! f_regionTextureVertexFloatBuffer this (JR.send (JR.send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initVertices_0)
        (JR.send (JR.get-field f_regionRectangleVertexFloatBuffer this) jm_put_1 (FloatBuffer.jm_wrap_1 (JR.get-field f_regionRectangleFloatArray this)))
        (JR.send (JR.get-field f_regionTextureVertexFloatBuffer this) jm_put_1 (FloatBuffer.jm_wrap_1 (JR.get-field f_regionTextureRectangleFloatArray this))))))
(define (OpenGLESGL11VBOImage.jnew_3 _image _bitmapFactory _textureFactory)
  (JR.clinitChain OpenGLESImage%)
  (define this (new OpenGLESGL11VBOImage% [jclass "OpenGLESGL11VBOImage"]))
  (OpenGLESGL11VBOImage.jinit_3 this _image _bitmapFactory _textureFactory)
  this)



