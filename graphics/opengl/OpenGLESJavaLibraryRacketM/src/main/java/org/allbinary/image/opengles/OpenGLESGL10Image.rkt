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
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLLogUtil.rkt" (OpenGLLogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/opengles/GLUtil.rkt" (GLUtil.jm_getInstance_0)])
(lazy-require ["./OpenGLESImageDraw.rkt" (OpenGLESImageDraw.jnew_0 OpenGLESImageDraw.jm_getInstance_0 OpenGLESImageDraw.jclassValue OpenGLESImageDraw.jinit_0)])
(provide (all-defined-out))
(provide (all-from-out "./OpenGLESImage.rkt"))

(define OpenGLESGL10Image%
  (class OpenGLESImage%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESGL10Image")
    (inherit/super jm_initTexture_1)
    (field [f_textureVertexFloatBuffer JR.null])
    (field [f_realOpenGLESImageDraw JR.null])
    (field [f_openGLESImageDraw JR.null])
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
            (JR.set-field! f_openGLESImageDraw this (JR.get-field f_realOpenGLESImageDraw this))
            (JR.send (OpenGLLogUtil.jm_getInstance_0) jm_logError_2 _gl10 this))))))
    (define/override (jm_drawRegion_9 _gl _viewHeight _x_src _y_src _width _height _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_openGLESImageDraw this) jm_drawRegion_9 _gl _viewHeight _x_src _y_src _width _height _x _y _z))))
    (define/override (jm_draw_4 _gl _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_openGLESImageDraw this) jm_draw_4 _gl _x _y _z))))))
(define (OpenGLESGL10Image.jclassValue) OpenGLESGL10Image%)
(JR.registerType "OpenGLESGL10Image" OpenGLESGL10Image%)

(JR.registerClass! OpenGLESGL10Image% OpenGLESImage% #f)

(define (OpenGLESGL10Image.jinit_3 this _image _bitmapFactory _textureFactory)
  (OpenGLESImage.jinit_3 this _image _bitmapFactory _textureFactory)
    (set-field! f_textureVertexFloatBuffer this (JR.send (JR.send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0))
    (set-field! f_realOpenGLESImageDraw this (let* (
      [_glUtil (GLUtil.jm_getInstance_0)]
      [_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0)]
      [_textureVertexFloatBuffer (get-field f_textureVertexFloatBuffer this)]
      [_regionTextureRectangleFloatArray (JR.newTypedArray #\F 0.0 8)]
      [_regionTextureVertexFloatBuffer (send (send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0)]
      [_regionRectangleFloatArray (JR.typedArray #\F (vector (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0) (JR.f32 0.0)))]
      [_regionRectangleVertexFloatBuffer (send (send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 3))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0)]
      [_openGLESImageProperties (get-field f_openGLESImageProperties this)]
      [janon_m1 (lambda (janonSelf _gl _viewHeight _x_src _y_src _width _height _x _y _z)
    (let ([_imageWidth JR.null][_imageHeight JR.null][_u_center JR.null][_v_center JR.null][_imageProcessor JR.null])
      (let/ec jreturn
            (set! _imageWidth (send this jm_getWidth_0))
            (set! _imageHeight (send this jm_getHeight_0))
            (vector-set! _regionRectangleFloatArray 7 (JR.f32 _viewHeight))
            (vector-set! _regionRectangleFloatArray 1 (JR.i32 (- (vector-ref _regionRectangleFloatArray 7) _height)))
            (vector-set! _regionRectangleFloatArray 3 _width)
            (vector-set! _regionRectangleFloatArray 4 (vector-ref _regionRectangleFloatArray 1))
            (vector-set! _regionRectangleFloatArray 9 (vector-ref _regionRectangleFloatArray 3))
            (vector-set! _regionRectangleFloatArray 10 (vector-ref _regionRectangleFloatArray 7))
            (vector-set! _regionTextureRectangleFloatArray 0 (JR.idiv _x_src _imageWidth))
            (vector-set! _regionTextureRectangleFloatArray 1 (JR.idiv (JR.i32 (+ _y_src _height)) _imageHeight))
            (vector-set! _regionTextureRectangleFloatArray 2 (JR.idiv (JR.i32 (+ _x_src _width)) _imageWidth))
            (vector-set! _regionTextureRectangleFloatArray 3 (vector-ref _regionTextureRectangleFloatArray 1))
            (vector-set! _regionTextureRectangleFloatArray 4 (vector-ref _regionTextureRectangleFloatArray 0))
            (vector-set! _regionTextureRectangleFloatArray 5 (JR.idiv _y_src _imageHeight))
            (vector-set! _regionTextureRectangleFloatArray 6 (vector-ref _regionTextureRectangleFloatArray 2))
            (vector-set! _regionTextureRectangleFloatArray 7 (vector-ref _regionTextureRectangleFloatArray 5))
            (set! _u_center (JR.fdiv (JR.i32 (+ (vector-ref _regionTextureRectangleFloatArray 0) (vector-ref _regionTextureRectangleFloatArray 2))) (JR.f32 2.0)))
            (set! _v_center (JR.fdiv (JR.i32 (+ (vector-ref _regionTextureRectangleFloatArray 5) (vector-ref _regionTextureRectangleFloatArray 1))) (JR.f32 2.0)))
            (send _glUtil jm_rotateUVs_4 _regionTextureRectangleFloatArray (JR.f32 (JR.i32 (- (get-field f_angle _openGLESImageProperties)))) _u_center _v_center)
            (send _gl jm_glPushMatrix_0)
            (set! _imageProcessor (get-field f_imageProcessor this))
            (send (get-field f_openGLESImageTranslate this) jm_translate_4 _gl this (JR.f32 _x) (JR.f32 (JR.i32 (- _y))))
            (send _imageProcessor jm_scale_3 _gl (get-field f_scaleX _openGLESImageProperties) (get-field f_scaleY _openGLESImageProperties))
            (send _imageProcessor jm_colorMask_5 _gl (get-field f_redf _openGLESImageProperties) (get-field f_greenf _openGLESImageProperties) (get-field f_bluef _openGLESImageProperties) (get-field f_alphaf _openGLESImageProperties))
            (send (get-field f_openGLESImageTranslate this) jm_translate2_2 _gl this)
            (send _regionRectangleVertexFloatBuffer jm_put_1 _regionRectangleFloatArray)
            (send _glUtil jm_position_2 _regionRectangleVertexFloatBuffer 0)
            (send _gl jm_glVertexPointer_4 3 (GL10.jstatic_GL_FLOAT) 0 _regionRectangleVertexFloatBuffer)
            (send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
            (send _gl jm_glEnable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (send _gl jm_glBindTexture_2 (GL10.jstatic_GL_TEXTURE_2D) (get-field f_textureID _openGLESImageProperties))
            (send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (send _regionTextureVertexFloatBuffer jm_put_1 _regionTextureRectangleFloatArray)
            (send _glUtil jm_position_2 _regionTextureVertexFloatBuffer 0)
            (send _gl jm_glTexCoordPointer_4 2 (GL10.jstatic_GL_FLOAT) 0 _regionTextureVertexFloatBuffer)
            (send _gl jm_glDrawArrays_3 (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
            (send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
            (send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (send _gl jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (send _gl jm_glPopMatrix_0))))]
      [janon_m2 (lambda (janonSelf _gl _x _y _z)
    (let ([_width JR.null][_height JR.null][_imageProcessor JR.null])
      (let/ec jreturn
            (set! _width (send this jm_getWidth_0))
            (set! _height (send this jm_getHeight_0))
            (vector-set! _regionRectangleFloatArray 7 (JR.f32 (send _displayInfoSingleton jm_getLastHeight_0)))
            (vector-set! _regionRectangleFloatArray 1 (JR.i32 (- (vector-ref _regionRectangleFloatArray 7) _height)))
            (vector-set! _regionRectangleFloatArray 3 (JR.f32 _width))
            (vector-set! _regionRectangleFloatArray 4 (vector-ref _regionRectangleFloatArray 1))
            (vector-set! _regionRectangleFloatArray 9 (vector-ref _regionRectangleFloatArray 3))
            (vector-set! _regionRectangleFloatArray 10 (vector-ref _regionRectangleFloatArray 7))
            (vector-set! _regionTextureRectangleFloatArray 0 (JR.f32 0.0))
            (vector-set! _regionTextureRectangleFloatArray 1 (JR.f32 1.0))
            (vector-set! _regionTextureRectangleFloatArray 2 (JR.f32 1.0))
            (vector-set! _regionTextureRectangleFloatArray 3 (JR.f32 1.0))
            (vector-set! _regionTextureRectangleFloatArray 4 (JR.f32 0.0))
            (vector-set! _regionTextureRectangleFloatArray 5 (JR.f32 0.0))
            (vector-set! _regionTextureRectangleFloatArray 6 (JR.f32 1.0))
            (vector-set! _regionTextureRectangleFloatArray 7 (JR.f32 0.0))
            (send _gl jm_glPushMatrix_0)
            (send (get-field f_openGLESImageTranslate this) jm_translate_4 _gl this (JR.f32 _x) (JR.f32 (JR.i32 (- _y))))
            (set! _imageProcessor (get-field f_imageProcessor this))
            (send _imageProcessor jm_scale_3 _gl (get-field f_scaleX _openGLESImageProperties) (get-field f_scaleY _openGLESImageProperties))
            (send _imageProcessor jm_colorMask_5 _gl (get-field f_redf _openGLESImageProperties) (get-field f_greenf _openGLESImageProperties) (get-field f_bluef _openGLESImageProperties) (get-field f_alphaf _openGLESImageProperties))
            (send (get-field f_openGLESImageTranslate this) jm_translate2_2 _gl this)
            (send _regionRectangleVertexFloatBuffer jm_put_1 _regionRectangleFloatArray)
            (send _glUtil jm_position_2 _regionRectangleVertexFloatBuffer 0)
            (send _gl jm_glVertexPointer_4 3 (GL10.jstatic_GL_FLOAT) 0 _regionRectangleVertexFloatBuffer)
            (send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
            (send _gl jm_glEnable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (send _gl jm_glBindTexture_2 (GL10.jstatic_GL_TEXTURE_2D) (get-field f_textureID _openGLESImageProperties))
            (send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (send _glUtil jm_rotateUVs_4 _regionTextureRectangleFloatArray (JR.f32 (JR.i32 (- (get-field f_angle _openGLESImageProperties)))) (JR.f32 0.5) (JR.f32 0.5))
            (send _glUtil jm_position_2 _textureVertexFloatBuffer 0)
            (send _textureVertexFloatBuffer jm_put_1 _regionTextureRectangleFloatArray)
            (send _glUtil jm_position_2 _textureVertexFloatBuffer 0)
            (send _gl jm_glTexCoordPointer_4 2 (GL10.jstatic_GL_FLOAT) 0 _textureVertexFloatBuffer)
            (send _gl jm_glDrawArrays_3 (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
            (send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
            (send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (send _gl jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (send _gl jm_glPopMatrix_0))))]
      [janon (new (class (OpenGLESImageDraw.jclassValue) (super-new)
        (define/override (jm_drawRegion_9 _gl _viewHeight _x_src _y_src _width _height _x _y _z) (janon_m1 this _gl _viewHeight _x_src _y_src _width _height _x _y _z))
        (define/override (jm_draw_4 _gl _x _y _z) (janon_m2 this _gl _x _y _z))) [jclass "OpenGLESImageDraw"])])
    (JR.clinitChain (OpenGLESImageDraw.jclassValue))
    (OpenGLESImageDraw.jinit_0 janon)
    janon))
    (set-field! f_openGLESImageDraw this (OpenGLESImageDraw.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initVertices_0))))
(define (OpenGLESGL10Image.jnew_3 _image _bitmapFactory _textureFactory)
  (JR.clinitChain OpenGLESImage%)
  (define this (new OpenGLESGL10Image% [jclass "OpenGLESGL10Image"]))
  (OpenGLESGL10Image.jinit_3 this _image _bitmapFactory _textureFactory)
  this)



