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
  "../../../../javax/microedition/lcdui/Image.rkt"
  "./OpenGLSurfaceChangedInterface.rkt")
(lazy-require ["../../../../javax/microedition/khronos/opengles/GL10.rkt" (GL10.jstatic_GL_TEXTURE_MIN_FILTER GL10.jstatic_GL_NEAREST GL10.jstatic_GL_TEXTURE_WRAP_S GL10.jstatic_GL_TEXTURE_2D GL10.jstatic_GL_TEXTURE_WRAP_T GL10.jstatic_GL_CLAMP_TO_EDGE)])
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../javax/microedition/lcdui/OpenGLESPostLoadPlatformImage.rkt" (OpenGLESPostLoadPlatformImage.jm_getInstance_0)])
(lazy-require ["../../../../javax/microedition/lcdui/PostLoadImageProcessor.rkt" (PostLoadImageProcessor.jstatic_NULL_POST_LOAD_IMAGE_PROCESSOR)])
(lazy-require ["../../../../org/allbinary/graphics/GraphicsStrings.rkt" (GraphicsStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/platform/graphics/PlatformBitmapBaseFactory.rkt" (PlatformBitmapBaseFactory.jstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY)])
(lazy-require ["../../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory.rkt" (PlatformTextureBaseFactory.jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./OpenGLESImageProcessor.rkt" (OpenGLESImageProcessor.jm_getInstance_0)])
(lazy-require ["./OpenGLESImageTranslate.rkt" (OpenGLESImageTranslate.jm_getInstance_0)])
(lazy-require ["./OpenGLESImageProperties.rkt" (OpenGLESImageProperties.jnew_0)])
(lazy-require ["./OpenGLImageCacheFactory.rkt" (OpenGLImageCacheFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./OpenGLSurfaceChangedInterface.rkt"))

;OpenGLESSWTJOGLImageJavaLibrary
(define OpenGLESImage%
  (class Image%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESImage")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_textureFactory JR.null])
    (field [f_openGLBitmap JR.null])
    (field [f_imageProcessor JR.null])
    (field [f_openGLESImageTranslate JR.null])
    (field [f_openGLESImageProperties JR.null])
    (define/override (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (* (JR.send (JR.get-field f_openGLBitmap this) jm_getHeight_0) (JR.get-field f_scaleY2 (JR.get-field f_openGLESImageProperties this))))))))
    (define/override (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (* (JR.send (JR.get-field f_openGLBitmap this) jm_getWidth_0) (JR.get-field f_scaleX2 (JR.get-field f_openGLESImageProperties this))))))))
    (define/public (jm_set_1 _gl)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_initTexture_1 _gl)
    (let ([_textures JR.null])
      (let/ec jreturn
        (when (not (JR.send (OpenGLESImage.jstatic_texture2dList) jm_contains_1 this))
            (begin
            (JR.send (OpenGLESImage.jstatic_texture2dList) jm_add_1 this)
            (set! _textures (JR.newTypedArray #\I 0 1))
            (JR.send _gl jm_glEnable_1 (GL10.jstatic_GL_TEXTURE_2D))
            (when (not (= (JR.get-field f_textureID (JR.get-field f_openGLESImageProperties this)) (JR.i32 (- 1))))
                (begin
                (vector-set! _textures 0 (JR.get-field f_textureID (JR.get-field f_openGLESImageProperties this)))
                (JR.send _gl jm_glDeleteTextures_3 1 _textures 0)))
            (JR.send _gl jm_glGenTextures_3 1 _textures 0)
            (JR.set-field! f_textureID (JR.get-field f_openGLESImageProperties this) (vector-ref _textures 0))
            (JR.send _gl jm_glBindTexture_2 (GL10.jstatic_GL_TEXTURE_2D) (JR.get-field f_textureID (JR.get-field f_openGLESImageProperties this)))
            (JR.send _gl jm_glTexParameterf_3 (GL10.jstatic_GL_TEXTURE_2D) (GL10.jstatic_GL_TEXTURE_MIN_FILTER) (GL10.jstatic_GL_NEAREST))
            (JR.send _gl jm_glTexParameterf_3 (GL10.jstatic_GL_TEXTURE_2D) (GL10.jstatic_GL_TEXTURE_WRAP_S) (GL10.jstatic_GL_CLAMP_TO_EDGE))
            (JR.send _gl jm_glTexParameterf_3 (GL10.jstatic_GL_TEXTURE_2D) (GL10.jstatic_GL_TEXTURE_WRAP_T) (GL10.jstatic_GL_CLAMP_TO_EDGE))
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_drawRegion_9 _gl _viewHeight _x_src _y_src _width _height _x _y _z)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_draw_4 _gl _x _y _z)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLESImage.jstatic_TYPE)))))
    (define/override (jm_toString_0)
    (let ([_graphicsStrings JR.null])
      (let/ec jreturn
        (set! _graphicsStrings (GraphicsStrings.jm_getInstance_0))
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send this jm_getName_0)) jm_append_1 (super jm_toString_0)) jm_append_1 (JR.get-field f_OPACITY _graphicsStrings)) jm_appendfloat_1 (JR.get-field f_alphaf (JR.get-field f_openGLESImageProperties this))) jm_toString_0)))))))
(define (OpenGLESImage.jclassValue) OpenGLESImage%)
(JR.registerType "OpenGLESImage" OpenGLESImage%)

(JR.registerClass! OpenGLESImage% Image% #f)

(define OpenGLESImage.jcell_NULL_OPENGL_IMAGE 'jnone)
(define (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)
  (JR.clinitChain Image%)
  (when (eq? OpenGLESImage.jcell_NULL_OPENGL_IMAGE 'jnone) (set! OpenGLESImage.jcell_NULL_OPENGL_IMAGE (OpenGLESImage.jnew_3 (NullImage.jstatic_NULL_IMAGE) (PlatformBitmapBaseFactory.jstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY) (PlatformTextureBaseFactory.jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY))))
  OpenGLESImage.jcell_NULL_OPENGL_IMAGE)
(define (OpenGLESImage.jsetstatic_NULL_OPENGL_IMAGE value)
  (JR.clinitChain Image%) (set! OpenGLESImage.jcell_NULL_OPENGL_IMAGE value))

(define OpenGLESImage.jcell_texture2dList 'jnone)
(define (OpenGLESImage.jstatic_texture2dList)
  (JR.clinitChain Image%)
  (when (eq? OpenGLESImage.jcell_texture2dList 'jnone) (set! OpenGLESImage.jcell_texture2dList (BasicArrayListD.jnew_0)))
  OpenGLESImage.jcell_texture2dList)
(define (OpenGLESImage.jsetstatic_texture2dList value)
  (JR.clinitChain Image%) (set! OpenGLESImage.jcell_texture2dList value))

(define OpenGLESImage.jcell_TYPE 'jnone)
(define (OpenGLESImage.jstatic_TYPE)
  (when (eq? OpenGLESImage.jcell_TYPE 'jnone) (set! OpenGLESImage.jcell_TYPE 4))
  OpenGLESImage.jcell_TYPE)
(define (OpenGLESImage.jsetstatic_TYPE value)
  (JR.clinitChain Image%) (set! OpenGLESImage.jcell_TYPE value))

(define (OpenGLESImage.jinit_3 this _image _bitmapFactory _textureFactory)
  (Image.jinit_2 this (JR.send _image jm_getName_0) (PostLoadImageProcessor.jstatic_NULL_POST_LOAD_IMAGE_PROCESSOR))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (set-field! f_imageProcessor this (OpenGLESImageProcessor.jm_getInstance_0))
    (set-field! f_openGLESImageTranslate this (OpenGLESImageTranslate.jm_getInstance_0))
    (set-field! f_openGLESImageProperties this (OpenGLESImageProperties.jnew_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_openGLBitmap this (JR.send _bitmapFactory jm_createBitmap_1 _image))
        (JR.set-field! f_textureFactory this _textureFactory)
        (JR.send (OpenGLImageCacheFactory.jm_getInstance_0) jm_init_1 this)
        (JR.set-field! f_platformImage this (OpenGLESPostLoadPlatformImage.jm_getInstance_0)))))
(define (OpenGLESImage.jnew_3 _image _bitmapFactory _textureFactory)
  (JR.clinitChain Image%)
  (define this (new OpenGLESImage% [jclass "OpenGLESImage"]))
  (OpenGLESImage.jinit_3 this _image _bitmapFactory _textureFactory)
  this)



