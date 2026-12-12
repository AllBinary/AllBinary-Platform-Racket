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
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 0.0)
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 1.0)
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 1.0)
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 1.0)
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 0.0)
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 0.0)
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 1.0)
        (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 0.0)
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
    (JR.set-field! f_textureVertexFloatBuffer this (JR.send (JR.send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0))
    (JR.set-field! f_realOpenGLESImageDraw this (let* (
      [_glUtil (GLUtil.jm_getInstance_0)]
      [_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0)]
      [_textureVertexFloatBuffer (JR.get-field f_textureVertexFloatBuffer this)]
      [_regionTextureRectangleFloatArray (JR.newTypedArray #\F 0.0 8)]
      [_regionTextureVertexFloatBuffer (JR.send (JR.send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0)]
      [_regionRectangleFloatArray (JR.typedArray #\F (vector 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))]
      [_regionRectangleVertexFloatBuffer (JR.send (JR.send (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 3))) jm_order_1 (ByteOrder.jm_nativeOrder_0)) jm_asFloatBuffer_0)]
      [_openGLESImageProperties (JR.get-field f_openGLESImageProperties this)]
      [janon_m1 (lambda (janonSelf _gl _viewHeight _x_src _y_src _width _height _x _y _z)
    (let ([_imageWidth JR.null][_imageHeight JR.null][_u_center JR.null][_v_center JR.null][_imageProcessor JR.null])
      (let/ec jreturn
            (set! _imageWidth (JR.send this jm_getWidth_0))
            (set! _imageHeight (JR.send this jm_getHeight_0))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 7 (JR.toDouble _viewHeight))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 1 (JR.i32 (- (vector-ref (JR.get-field f_regionRectangleFloatArray this) 7) _height)))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 3 _width)
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 4 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 1))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 9 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 3))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 10 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 7))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 0 (JR.idiv _x_src _imageWidth))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 1 (JR.idiv (JR.i32 (+ _y_src _height)) _imageHeight))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 2 (JR.idiv (JR.i32 (+ _x_src _width)) _imageWidth))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 3 (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 1))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 4 (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 0))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 5 (JR.idiv _y_src _imageHeight))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 6 (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 2))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 7 (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 5))
            (set! _u_center (/ (JR.i32 (+ (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 0) (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 2))) 2.0))
            (set! _v_center (/ (JR.i32 (+ (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 5) (vector-ref (JR.get-field f_regionTextureRectangleFloatArray this) 1))) 2.0))
            (JR.send (JR.get-field f_glUtil this) jm_rotateUVs_4 (JR.get-field f_regionTextureRectangleFloatArray this) (JR.toDouble (JR.i32 (- (JR.get-field f_angle (JR.get-field f_openGLESImageProperties this))))) _u_center _v_center)
            (JR.send _gl jm_glPushMatrix_0)
            (set! _imageProcessor (JR.get-field f_imageProcessor this))
            (JR.send (JR.get-field f_openGLESImageTranslate this) jm_translate_4 _gl this (JR.toDouble _x) (JR.toDouble (JR.i32 (- _y))))
            (JR.send _imageProcessor jm_scale_3 _gl (JR.get-field f_scaleX (JR.get-field f_openGLESImageProperties this)) (JR.get-field f_scaleY (JR.get-field f_openGLESImageProperties this)))
            (JR.send _imageProcessor jm_colorMask_5 _gl (JR.get-field f_redf (JR.get-field f_openGLESImageProperties this)) (JR.get-field f_greenf (JR.get-field f_openGLESImageProperties this)) (JR.get-field f_bluef (JR.get-field f_openGLESImageProperties this)) (JR.get-field f_alphaf (JR.get-field f_openGLESImageProperties this)))
            (JR.send (JR.get-field f_openGLESImageTranslate this) jm_translate2_2 _gl this)
            (JR.send (JR.get-field f_regionRectangleVertexFloatBuffer this) jm_put_1 (JR.get-field f_regionRectangleFloatArray this))
            (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_regionRectangleVertexFloatBuffer this) 0)
            (JR.send _gl jm_glVertexPointer_4 3 (GL10.jstatic_GL_FLOAT) 0 (JR.get-field f_regionRectangleVertexFloatBuffer this))
            (JR.send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
            (JR.send _gl jm_glEnable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (JR.send _gl jm_glBindTexture_2 (GL10.jstatic_GL_TEXTURE_2D) (JR.get-field f_textureID (JR.get-field f_openGLESImageProperties this)))
            (JR.send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (JR.send (JR.get-field f_regionTextureVertexFloatBuffer this) jm_put_1 (JR.get-field f_regionTextureRectangleFloatArray this))
            (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_regionTextureVertexFloatBuffer this) 0)
            (JR.send _gl jm_glTexCoordPointer_4 2 (GL10.jstatic_GL_FLOAT) 0 (JR.get-field f_regionTextureVertexFloatBuffer this))
            (JR.send _gl jm_glDrawArrays_3 (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
            (JR.send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
            (JR.send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (JR.send _gl jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (JR.send _gl jm_glPopMatrix_0))))]
      [janon_m2 (lambda (janonSelf _gl _x _y _z)
    (let ([_width JR.null][_height JR.null][_imageProcessor JR.null])
      (let/ec jreturn
            (set! _width (JR.send this jm_getWidth_0))
            (set! _height (JR.send this jm_getHeight_0))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 7 (JR.toDouble (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastHeight_0)))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 1 (JR.i32 (- (vector-ref (JR.get-field f_regionRectangleFloatArray this) 7) _height)))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 3 (JR.toDouble _width))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 4 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 1))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 9 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 3))
            (vector-set! (JR.get-field f_regionRectangleFloatArray this) 10 (vector-ref (JR.get-field f_regionRectangleFloatArray this) 7))
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 0 0.0)
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 1 1.0)
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 2 1.0)
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 3 1.0)
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 4 0.0)
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 5 0.0)
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 6 1.0)
            (vector-set! (JR.get-field f_regionTextureRectangleFloatArray this) 7 0.0)
            (JR.send _gl jm_glPushMatrix_0)
            (JR.send (JR.get-field f_openGLESImageTranslate this) jm_translate_4 _gl this (JR.toDouble _x) (JR.toDouble (JR.i32 (- _y))))
            (set! _imageProcessor (JR.get-field f_imageProcessor this))
            (JR.send _imageProcessor jm_scale_3 _gl (JR.get-field f_scaleX (JR.get-field f_openGLESImageProperties this)) (JR.get-field f_scaleY (JR.get-field f_openGLESImageProperties this)))
            (JR.send _imageProcessor jm_colorMask_5 _gl (JR.get-field f_redf (JR.get-field f_openGLESImageProperties this)) (JR.get-field f_greenf (JR.get-field f_openGLESImageProperties this)) (JR.get-field f_bluef (JR.get-field f_openGLESImageProperties this)) (JR.get-field f_alphaf (JR.get-field f_openGLESImageProperties this)))
            (JR.send (JR.get-field f_openGLESImageTranslate this) jm_translate2_2 _gl this)
            (JR.send (JR.get-field f_regionRectangleVertexFloatBuffer this) jm_put_1 (JR.get-field f_regionRectangleFloatArray this))
            (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_regionRectangleVertexFloatBuffer this) 0)
            (JR.send _gl jm_glVertexPointer_4 3 (GL10.jstatic_GL_FLOAT) 0 (JR.get-field f_regionRectangleVertexFloatBuffer this))
            (JR.send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
            (JR.send _gl jm_glEnable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (JR.send _gl jm_glBindTexture_2 (GL10.jstatic_GL_TEXTURE_2D) (JR.get-field f_textureID (JR.get-field f_openGLESImageProperties this)))
            (JR.send _gl jm_glEnableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (JR.send (JR.get-field f_glUtil this) jm_rotateUVs_4 (JR.get-field f_regionTextureRectangleFloatArray this) (JR.toDouble (JR.i32 (- (JR.get-field f_angle (JR.get-field f_openGLESImageProperties this))))) 0.5 0.5)
            (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_textureVertexFloatBuffer this) 0)
            (JR.send (JR.get-field f_textureVertexFloatBuffer this) jm_put_1 (JR.get-field f_regionTextureRectangleFloatArray this))
            (JR.send (JR.get-field f_glUtil this) jm_position_2 (JR.get-field f_textureVertexFloatBuffer this) 0)
            (JR.send _gl jm_glTexCoordPointer_4 2 (GL10.jstatic_GL_FLOAT) 0 (JR.get-field f_textureVertexFloatBuffer this))
            (JR.send _gl jm_glDrawArrays_3 (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
            (JR.send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_VERTEX_ARRAY))
            (JR.send _gl jm_glDisableClientState_1 (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (JR.send _gl jm_glDisable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (JR.send _gl jm_glPopMatrix_0))))]
      [janon (new (class (OpenGLESImageDraw.jclassValue) (super-new)
        (define/override (jm_drawRegion_9 _gl _viewHeight _x_src _y_src _width _height _x _y _z) (janon_m1 this _gl _viewHeight _x_src _y_src _width _height _x _y _z))
        (define/override (jm_draw_4 _gl _x _y _z) (janon_m2 this _gl _x _y _z))) [jclass "OpenGLESImageDraw"])])
    (JR.clinitChain (OpenGLESImageDraw.jclassValue))
    (OpenGLESImageDraw.jinit_0 janon)
    janon))
    (JR.set-field! f_openGLESImageDraw this (OpenGLESImageDraw.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initVertices_0))))
(define (OpenGLESGL10Image.jnew_3 _image _bitmapFactory _textureFactory)
  (JR.clinitChain OpenGLESImage%)
  (define this (new OpenGLESGL10Image% [jclass "OpenGLESGL10Image"]))
  (OpenGLESGL10Image.jinit_3 this _image _bitmapFactory _textureFactory)
  this)



