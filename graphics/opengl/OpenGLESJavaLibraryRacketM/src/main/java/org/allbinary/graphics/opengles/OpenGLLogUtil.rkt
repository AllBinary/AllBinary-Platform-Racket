#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../javax/microedition/khronos/opengles/GL10.rkt" (GL10.jstatic_GL_NO_ERROR GL10.jstatic_GL_MAX_TEXTURE_SIZE)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLStrings.rkt" (OpenGLStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(provide (all-defined-out))

(define OpenGLLogUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLLogUtil")
    (field [f_MAX_TEXTURE JR.null])
    (field [f_LOG_ERROR JR.null])
    (field [f_IMAGE JR.null])
    (define/public (jm_logError_1 _gl)
    (let ([_error JR.null][_stringBuffer JR.null][_maxTextureSize JR.null])
      (let/ec jreturn
        (set! _error (JR.send _gl jm_glGetError_0))
        (when (not (= _error (GL10.jstatic_GL_NO_ERROR)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_GL_ERROR_LABEL (OpenGLStrings.jm_getInstance_0)))
            (JR.send _stringBuffer jm_appendint_1 _error)
            (when (= _error 1281)
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_TEXTURE this))
                (set! _maxTextureSize (JR.newTypedArray #\I 0 1))
                (JR.send _gl jm_glGetIntegerv_3 (GL10.jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSize 0)
                (JR.send _stringBuffer jm_appendint_1 (vector-ref _maxTextureSize 0))))
            (if (= _error 1280)
                (begin
                (PreLogUtil.jm_put_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_SET (OpenGLStrings.jm_getInstance_0))))
                (begin
                (ForcedLogUtil.jm_log_2 (JR.send _stringBuffer jm_toString_0) this))))))))
    (define/public (jm_logError_2 _gl _image)
    (let ([_error JR.null][_stringBuffer JR.null][_maxTextureSize JR.null])
      (let/ec jreturn
        (set! _error (JR.send _gl jm_glGetError_0))
        (when (not (= _error (GL10.jstatic_GL_NO_ERROR)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_GL_ERROR_LABEL (OpenGLStrings.jm_getInstance_0)))
            (JR.send _stringBuffer jm_appendint_1 _error)
            (when (= _error 1281)
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_TEXTURE this))
                (set! _maxTextureSize (JR.newTypedArray #\I 0 1))
                (JR.send _gl jm_glGetIntegerv_3 (GL10.jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSize 0)
                (JR.send _stringBuffer jm_appendint_1 (vector-ref _maxTextureSize 0))))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_IMAGE this))
            (JR.send _stringBuffer jm_append_1 (JR.send _image jm_toString_0))
            (PreLogUtil.jm_put_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_LOG_ERROR this)))))))))
(define (OpenGLLogUtil.jclassValue) OpenGLLogUtil%)
(JR.registerType "OpenGLLogUtil" OpenGLLogUtil%)

(define OpenGLLogUtil.jcell_instance 'jnone)
(define (OpenGLLogUtil.jstatic_instance)
  (when (eq? OpenGLLogUtil.jcell_instance 'jnone) (set! OpenGLLogUtil.jcell_instance (OpenGLLogUtil.jnew_0)))
  OpenGLLogUtil.jcell_instance)
(define (OpenGLLogUtil.jsetstatic_instance value) (set! OpenGLLogUtil.jcell_instance value))

(define (OpenGLLogUtil.jinit_0 this)
    (set-field! f_MAX_TEXTURE this " Max Texture Size: ")
    (set-field! f_LOG_ERROR this "logError")
    (set-field! f_IMAGE this " Image: ")
  (void))
(define (OpenGLLogUtil.jnew_0)
  (define this (new OpenGLLogUtil% [jclass "OpenGLLogUtil"]))
  (OpenGLLogUtil.jinit_0 this)
  this)

(define (OpenGLLogUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLLogUtil.jstatic_instance)))))



