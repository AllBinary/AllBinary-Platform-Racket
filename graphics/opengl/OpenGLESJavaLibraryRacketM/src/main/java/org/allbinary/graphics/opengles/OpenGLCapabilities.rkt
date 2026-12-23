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
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../javax/microedition/khronos/opengles/GL10.rkt"
  "../../../../javax/microedition/khronos/opengles/GL11.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/AndroidUtil.rkt" (AndroidUtil.jm_isAndroid_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESGL10ImageFactory.rkt" (OpenGLESGL10ImageFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESGL11VBOImageFactory.rkt" (OpenGLESGL11VBOImageFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLImageSpecificFactory.rkt" (OpenGLImageSpecificFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/tokens/Tokenizer.rkt" (Tokenizer.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define OpenGLCapabilities%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLCapabilities")
    (field [f_logUtil JR.null])
    (field [f_CUSTOM_GL_SURFACE_VIEW #f])
    (field [f_stringUtil JR.null])
    (field [f_initialized #f])
    (field [f_glVersionString JR.null])
    (field [f_glShaderVersionString JR.null])
    (field [f_shaderVersion 0])
    (field [f_glRenderer JR.null])
    (field [f_glVendor JR.null])
    (field [f_glExtensions JR.null])
    (field [f_possiblyAccelerated #f])
    (field [f_acceleratedString JR.null])
    (field [f_maxTextureSize 0])
    (field [f_VERSION_1_0 JR.null])
    (field [f_VERSION_1_1 JR.null])
    (field [f_VERSION_2_0 JR.null])
    (field [f_VERSION_3_0 JR.null])
    (field [f_VERSION_3_1 JR.null])
    (field [f_VERSION_3_2 JR.null])
    (field [f_VERSION_HIGHER_THAN_EXISTS JR.null])
    (field [f_VERSION_UNK JR.null])
    (field [f_GL_EXT_GPU_SHADER_100 JR.null])
    (field [f_GL_EXT_GPU_SHADER4 JR.null])
    (field [f_glVersion JR.null])
    (field [f_glInstanceVersion JR.null])
    (field [f_glExtensionDrawTexture #f])
    (field [f_glThreedDrawTexture #f])
    (field [f_glExtensionGPUShader4 #f])
    (field [f_glExtensionGPUShader100 #f])
    (field [f_vertexBufferObjectSupport #f])
    (define/public (jm_isInitialized_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_initialized this)))))
    (define/public (jm_requireInitialization_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_initCapabilities_1 _gl)
    (let ([_METHOD_NAME JR.null][_features JR.null][_openGLFeatureFactory JR.null][_openGLImageSpecificFactory JR.null][_stringBuffer JR.null][_GL_SHADING_LANGUAGE_VERSION JR.null][_fixedES JR.null][_startIndex JR.null][_commonStrings JR.null][_stringUtil JR.null][_maxTextureSizeArray JR.null])
      (let/ec jreturn
        (set! _METHOD_NAME "initGLCapabilities")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this _METHOD_NAME _e)))])
            (set! _features (Features.jm_getInstance_0))
            (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
            (set! _openGLImageSpecificFactory (OpenGLImageSpecificFactory.jm_getInstance_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.set-field! f_glVersionString this (JR.send _gl jm_glGetString_1 (GL10.jstatic_GL_VERSION)))
            (set! _GL_SHADING_LANGUAGE_VERSION #x8b8c)
            (set! _fixedES (and (not (JR.null? (JR.get-field f_glVersionString this))) (or (or (JR.startsWith (JR.get-field f_glVersionString this) "OpenGL ES-CM 1.") (JR.startsWith (JR.get-field f_glVersionString this) "OpenGL ES-CL 1.")) (JR.startsWith (JR.get-field f_glVersionString this) "OpenGL ES 1."))))
            (JR.set-field! f_glShaderVersionString this (if _fixedES JR.null (JR.send _gl jm_glGetString_1 _GL_SHADING_LANGUAGE_VERSION)))
            (when (JR.null? (JR.get-field f_glShaderVersionString this))
                (begin
                (JR.set-field! f_glShaderVersionString this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this _METHOD_NAME _e)))])
                (when (and (not (JR.null? (JR.get-field f_glShaderVersionString this))) (>= (JR.indexOf (JR.get-field f_glShaderVersionString this) (char->integer #\.)) 0))
                    (begin
                    (set! _startIndex (JR.lastIndexOf (JR.get-field f_glShaderVersionString this) 32))
                    (when (>= _startIndex 0)
                        (begin
                        (JR.set-field! f_glShaderVersionString this (JR.substring (JR.get-field f_glShaderVersionString this) (JR.i32 (+ _startIndex 1))))))
                    (JR.set-field! f_shaderVersion this (Integer.jm_parseInt_1 (JR.replace (JR.get-field f_glShaderVersionString this) (JR.get-field f_PERIOD (CommonSeps.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
            (JR.set-field! f_glRenderer this (JR.send _gl jm_glGetString_1 (GL10.jstatic_GL_RENDERER)))
            (JR.set-field! f_glVendor this (JR.send _gl jm_glGetString_1 (GL10.jstatic_GL_VENDOR)))
            (JR.set-field! f_glExtensions this (JR.send _gl jm_glGetString_1 (GL10.jstatic_GL_EXTENSIONS)))
            (if (>= (JR.indexOf (JR.get-field f_glExtensions this) (JR.get-field f_GL_EXT_GPU_SHADER_100 this)) 0)
                (begin
                (JR.set-field! f_glExtensionGPUShader100 this #t))
                (begin
                (JR.set-field! f_glExtensionGPUShader100 this #f)))
            (if (>= (JR.indexOf (JR.get-field f_glExtensions this) (JR.get-field f_GL_EXT_GPU_SHADER4 this)) 0)
                (begin
                (JR.set-field! f_glExtensionGPUShader4 this #t))
                (begin
                (JR.set-field! f_glExtensionGPUShader4 this #f)))
            (when (JR.null? (JR.get-field f_glRenderer this))
                (begin
                (JR.set-field! f_glRenderer this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))))
            (if (>= (JR.indexOf (JR.toLowerCase (JR.get-field f_glRenderer this)) "pixelflinger") 0)
                (begin
                (JR.set-field! f_acceleratedString this (JR.concat "Probably Not for " (JR.get-field f_glRenderer this)))
                (JR.set-field! f_possiblyAccelerated this #f))
                (begin
                (JR.set-field! f_acceleratedString this (JR.concat "Probably for " (JR.get-field f_glRenderer this)))
                (JR.set-field! f_possiblyAccelerated this #t)))
            (JR.set-field! f_glExtensionDrawTexture this #f)
            (if (JR.null? (JR.get-field f_glVersionString this))
                (begin
                (JR.set-field! f_glVersionString this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
                (JR.set-field! f_glVersion this (JR.get-field f_VERSION_UNK this)))
                (if (>= (JR.indexOf (JR.get-field f_glVersionString this) " 1.0") 0)
                (begin
                (JR.set-field! f_glVersion this (JR.get-field f_VERSION_1_0 this)))
                (if (>= (JR.indexOf (JR.get-field f_glVersionString this) " 1.1") 0)
                (begin
                (JR.set-field! f_glVersion this (JR.get-field f_VERSION_1_1 this)))
                (if (JR.startsWith (JR.get-field f_glVersionString this) "OpenGL ES 2.0")
                (begin
                (JR.set-field! f_glVersion this (JR.get-field f_VERSION_2_0 this)))
                (if (JR.startsWith (JR.get-field f_glVersionString this) "OpenGL ES 3.0")
                (begin
                (JR.set-field! f_glVersion this (JR.get-field f_VERSION_3_0 this)))
                (if (JR.startsWith (JR.get-field f_glVersionString this) "OpenGL ES 3.1")
                (begin
                (JR.set-field! f_glVersion this (JR.get-field f_VERSION_3_1 this)))
                (if (JR.startsWith (JR.get-field f_glVersionString this) "OpenGL ES 3.2")
                (begin
                (JR.set-field! f_glVersion this (JR.get-field f_VERSION_3_2 this)))
                (begin
                (JR.set-field! f_glVersion this (JR.get-field f_VERSION_UNK this))))))))))
            (if (is-a? _gl GL11%)
                (begin
                (JR.set-field! f_glInstanceVersion this (JR.get-field f_VERSION_1_1 this)))
                (when (is-a? _gl GL10%)
                (begin
                (JR.set-field! f_glInstanceVersion this (JR.get-field f_VERSION_1_0 this)))))
            (when (JR.null? (JR.get-field f_glVendor this))
                (begin
                (JR.set-field! f_glVendor this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))))
            (when (JR.null? (JR.get-field f_glExtensions this))
                (begin
                (JR.set-field! f_glExtensions this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))))
            (when (JR.get-field f_possiblyAccelerated this)
                (begin
                (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "VBO:?") jm_appendboolean_1 (eq? (JR.get-field f_glInstanceVersion this) (JR.get-field f_VERSION_1_1 this))) jm_append_1 "||") jm_appendboolean_1 (JR.send this jm_isExtension_1 (JR.get-field f_OPENGL_VERTEX_BUFFER_OBJECT _openGLFeatureFactory))) jm_toString_0) this _METHOD_NAME)
                (when (or (eq? (JR.get-field f_glInstanceVersion this) (JR.get-field f_VERSION_1_1 this)) (JR.send this jm_isExtension_1 (JR.get-field f_OPENGL_VERTEX_BUFFER_OBJECT _openGLFeatureFactory)))
                    (begin
                    (if (AndroidUtil.jm_isAndroid_0)
                        (begin
                        (PreLogUtil.jm_put_3 "VBO implementation was detected, but disabled by default for Android" this _METHOD_NAME))
                        (begin
                        (PreLogUtil.jm_put_3 "VBO implementation was detected, but disabled for now" this _METHOD_NAME)))))))
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (if (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL_AUTO_SELECT _openGLFeatureFactory))
                (begin
                (if (JR.get-field f_vertexBufferObjectSupport this)
                    (begin
                    (JR.send _openGLImageSpecificFactory jm_setImageFactory_1 (OpenGLESGL11VBOImageFactory.jnew_0)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "OpenGL is on but ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.get-field f_OPENGL_DRAW_TEXTURE _openGLFeatureFactory)))
                    (JR.send _stringBuffer jm_append_1 " was not available")
                    (PreLogUtil.jm_put_3 (JR.send _stringBuffer jm_toString_0) this _METHOD_NAME)
                    (JR.send _openGLImageSpecificFactory jm_setImageFactory_1 (OpenGLESGL10ImageFactory.jnew_0)))))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.get-field f_OPENGL_AUTO_SELECT _openGLFeatureFactory)))
                (JR.send _stringBuffer jm_append_1 " is not on")
                (PreLogUtil.jm_put_3 (JR.send _stringBuffer jm_toString_0) this _METHOD_NAME)
                (JR.send _openGLImageSpecificFactory jm_setImageFactory_1 (OpenGLESGL10ImageFactory.jnew_0))))
            (set! _maxTextureSizeArray (JR.newTypedArray #\I 0 1))
            (JR.send _gl jm_glGetIntegerv_3 (GL10.jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSizeArray 0)
            (JR.set-field! f_maxTextureSize this (vector-ref _maxTextureSizeArray 0))
            (JR.set-field! f_initialized this #t)))))
    (define/public (jm_isExtension_1 _gameFeature)
    (let ([_index JR.null])
      (let/ec jreturn
        (set! _index (JR.indexOf (JR.get-field f_glExtensions this) (JR.send _gameFeature jm_getName_0)))
        (if (>= _index 0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isGlExtensionDrawTexture_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (jreturn (JR.get-field f_glExtensionDrawTexture this)))))
    (define/public (jm_isGlExtensionGPUShader100_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_glExtensionGPUShader100 this)))))
    (define/public (jm_isGlExtensionGPUShader4_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (jreturn (JR.get-field f_glExtensionGPUShader4 this)))))
    (define/public (jm_getGlVersion_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (jreturn (JR.get-field f_glVersion this)))))
    (define/public (jm_getGlVersionString_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (jreturn (JR.get-field f_glVersionString this)))))
    (define/public (jm_getGlShaderVersion_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (jreturn (JR.get-field f_glShaderVersionString this)))))
    (define/public (jm_isGlThreedDrawTexture_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (jreturn (JR.get-field f_glThreedDrawTexture this)))))
    (define/public (jm_getGlRenderer_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (jreturn (JR.get-field f_glRenderer this)))))
    (define/public (jm_isVertexBufferObjectSupport_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (jreturn (JR.get-field f_vertexBufferObjectSupport this)))))
    (define/public (jm_isTextureSizeValid_1 _widthAndHeight)
    (let ()
      (let/ec jreturn
        (JR.send this jm_requireInitialization_0)
        (when (>= (JR.get-field f_maxTextureSize this) _widthAndHeight)
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_toString_0)
    (let ([_commonSeps JR.null][_stringBuffer JR.null][_tokenizer JR.null][_list JR.null][_size JR.null][_index JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "GL_VERSION: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_glVersionString this))
        (JR.send _stringBuffer jm_append_1 " GL_SHADING_LANGUAGE_VERSION: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_glShaderVersionString this))
        (JR.send _stringBuffer jm_append_1 " GL_RENDERER: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_glRenderer this))
        (JR.send _stringBuffer jm_append_1 " GL_VENDOR: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_glVendor this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 " Is Accelerated: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_acceleratedString this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 " VBO Support: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isVertexBufferObjectSupport_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 " Max Texture Size: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_maxTextureSize this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 " GL_EXTENSIONS: ")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_TOSTRING _commonStrings) _e)))])
            (set! _tokenizer (Tokenizer.jnew_1 (JR.get-field f_SPACE _commonSeps)))
            (set! _list (JR.send _tokenizer jm_getTokensFromString_2 (JR.get-field f_glExtensions this) (BasicArrayListD.jnew_0)))
            (set! _size (JR.send _list jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_stringUtil this) jm_toString_1 (vector-ref (JR.get-field f_objectArray _list) _index))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (OpenGLCapabilities.jclassValue) OpenGLCapabilities%)
(JR.registerType "OpenGLCapabilities" OpenGLCapabilities%)

(define OpenGLCapabilities.jcell_instance 'jnone)
(define (OpenGLCapabilities.jstatic_instance)
  (when (eq? OpenGLCapabilities.jcell_instance 'jnone) (set! OpenGLCapabilities.jcell_instance (OpenGLCapabilities.jnew_0)))
  OpenGLCapabilities.jcell_instance)
(define (OpenGLCapabilities.jsetstatic_instance value) (set! OpenGLCapabilities.jcell_instance value))

(define (OpenGLCapabilities.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_CUSTOM_GL_SURFACE_VIEW this #t)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_initialized this #f)
    (set-field! f_glVersionString this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_glShaderVersionString this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_shaderVersion this 0)
    (set-field! f_glRenderer this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_glVendor this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_glExtensions this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    
    (set-field! f_acceleratedString this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_maxTextureSize this 64)
    (set-field! f_VERSION_1_0 this "1.0")
    (set-field! f_VERSION_1_1 this "1.1")
    (set-field! f_VERSION_2_0 this "2.0")
    (set-field! f_VERSION_3_0 this "3.0")
    (set-field! f_VERSION_3_1 this "3.1")
    (set-field! f_VERSION_3_2 this "3.2")
    (set-field! f_VERSION_HIGHER_THAN_EXISTS this "999.999")
    (set-field! f_VERSION_UNK this "Unk")
    (set-field! f_GL_EXT_GPU_SHADER_100 this "GL_ARB_shading_language_100")
    (set-field! f_GL_EXT_GPU_SHADER4 this "GL_EXT_gpu_shader4")
    (set-field! f_glVersion this (JR.get-field f_glVersionString this))
    (set-field! f_glInstanceVersion this (JR.get-field f_VERSION_UNK this))
    
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (OpenGLCapabilities.jnew_0)
  (define this (new OpenGLCapabilities% [jclass "OpenGLCapabilities"]))
  (OpenGLCapabilities.jinit_0 this)
  this)

(define (OpenGLCapabilities.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLCapabilities.jstatic_instance)))))



