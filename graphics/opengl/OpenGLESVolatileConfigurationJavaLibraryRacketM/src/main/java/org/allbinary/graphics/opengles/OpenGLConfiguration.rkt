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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener.rkt" (ChangedGameFeatureListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/MainFeatureFactory.rkt" (MainFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define OpenGLConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLConfiguration")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_opengl #f])
    (field [f_type JR.null])
    (field [f_imageColor JR.null])
    (field [f_color JR.null])
    (field [f_versionSelector JR.null])
    (define/public (jm_write_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_init_0)
    (let ([_features JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (JR.send (ChangedGameFeatureListener.jm_getInstance_0) jm_isChangedFeature_1 (JR.get-field f_STATIC (MainFeatureFactory.jm_getInstance_0)))
            (begin
            (if (JR.send this jm_isOpenGL_0)
                (begin
                (when (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0))))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Turning on OpenGL" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
                    (JR.send _features jm_addDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Using OpenGL Type Feature: " (JR.str (JR.send this jm_getType_0))) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
                    (JR.send _features jm_addDefault_1 (JR.send this jm_getType_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Using OpenGL ImageColor Feature: " (JR.str (JR.send this jm_getImageColor_0))) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
                    (JR.send _features jm_addDefault_1 (JR.send this jm_getImageColor_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Using OpenGL Color Feature: " (JR.str (JR.send this jm_getColor_0))) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
                    (JR.send _features jm_addDefault_1 (JR.send this jm_getColor_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Using OpenGL Version Selector Feature: " (JR.str (JR.send this jm_getVersionSelector_0))) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
                    (JR.send _features jm_addDefault_1 (JR.send this jm_getVersionSelector_0)))))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "OpenGL is Off" this (JR.get-field f_INIT (JR.get-field f_commonStrings this))))))
            (begin
            (when (and (JR.send this jm_isOpenGL_0) (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))))
                (begin
                (PreLogUtil.jm_put_3 "OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))))
        (PreLogUtil.jm_put_3 (JR.send this jm_toString_0) this (JR.get-field f_INIT (JR.get-field f_commonStrings this))))))
    (define/public (jm_update_2 _gameFeature _colorLocked)
    (let ([_features JR.null][_openGLFeatureFactory JR.null][_modified JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (set! _modified #f)
        (when (eq? _gameFeature (JR.get-field f_OPENGL _openGLFeatureFactory))
            (begin
            (if (JR.send _features jm_isFeature_1 _gameFeature)
                (begin
                (when (not (JR.send this jm_isOpenGL_0))
                    (begin
                    (JR.send this jm_setOpenGL_1 #t)
                    (set! _modified #t))))
                (begin
                (when (JR.send this jm_isOpenGL_0)
                    (begin
                    (JR.send this jm_setOpenGL_1 #f)
                    (set! _modified #t)))))))
        (when (or (eq? _gameFeature (JR.get-field f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS _openGLFeatureFactory)) (eq? _gameFeature (JR.get-field f_OPENGL_AS_GAME_THREAD _openGLFeatureFactory)))
            (begin
            (when (JR.send _features jm_isFeature_1 _gameFeature)
                (begin
                (when (not (eq? _gameFeature (JR.send this jm_getType_0)))
                    (begin
                    (JR.send this jm_setType_1 _gameFeature)
                    (set! _modified #t)))))))
        (when (or (or (eq? _gameFeature (JR.get-field f_IMAGE_COLOR_DEPTH_4444 _openGLFeatureFactory)) (eq? _gameFeature (JR.get-field f_IMAGE_COLOR_DEPTH_565 _openGLFeatureFactory))) (eq? _gameFeature (JR.get-field f_IMAGE_COLOR_DEPTH_8888 _openGLFeatureFactory)))
            (begin
            (when (JR.send _features jm_isFeature_1 _gameFeature)
                (begin
                (when (not (eq? (JR.send this jm_getImageColor_0) _gameFeature))
                    (begin
                    (JR.send this jm_setImageColor_1 _gameFeature)
                    (when _colorLocked
                        (begin
                        (if (eq? _gameFeature (JR.get-field f_IMAGE_COLOR_DEPTH_4444 _openGLFeatureFactory))
                            (begin
                            (JR.send this jm_setColor_1 (JR.get-field f_OPENGL_COLOR_DEPTH_4444 _openGLFeatureFactory)))
                            (if (eq? _gameFeature (JR.get-field f_IMAGE_COLOR_DEPTH_565 _openGLFeatureFactory))
                            (begin
                            (JR.send this jm_setColor_1 (JR.get-field f_OPENGL_COLOR_DEPTH_565 _openGLFeatureFactory)))
                            (when (eq? _gameFeature (JR.get-field f_IMAGE_COLOR_DEPTH_8888 _openGLFeatureFactory))
                            (begin
                            (JR.send this jm_setColor_1 (JR.get-field f_OPENGL_COLOR_DEPTH_8888 _openGLFeatureFactory))))))))
                    (set! _modified #t)))))))
        (when (or (or (eq? _gameFeature (JR.get-field f_OPENGL_COLOR_DEPTH_4444 _openGLFeatureFactory)) (eq? _gameFeature (JR.get-field f_OPENGL_COLOR_DEPTH_565 _openGLFeatureFactory))) (eq? _gameFeature (JR.get-field f_OPENGL_COLOR_DEPTH_8888 _openGLFeatureFactory)))
            (begin
            (when (JR.send _features jm_isFeature_1 _gameFeature)
                (begin
                (when (not (eq? (JR.send this jm_getColor_0) _gameFeature))
                    (begin
                    (JR.send this jm_setColor_1 _gameFeature)
                    (set! _modified #t)))))))
        (when (or (eq? _gameFeature (JR.get-field f_OPENGL_AUTO_SELECT _openGLFeatureFactory)) (eq? _gameFeature (JR.get-field f_OPENGL_MINIMUM _openGLFeatureFactory)))
            (begin
            (when (JR.send _features jm_isFeature_1 _gameFeature)
                (begin
                (JR.send this jm_setVersionSelector_1 _gameFeature)))
            (set! _modified #t))))))
    (define/public (jm_setOpenGL_1 _opengl)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_opengl this _opengl))))
    (define/public (jm_isOpenGL_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_opengl this)))))
    (define/public (jm_setImageColor_1 _imageColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageColor this _imageColor))))
    (define/public (jm_getImageColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageColor this)))))
    (define/public (jm_setColor_1 _color)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_color this _color))))
    (define/public (jm_getColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_color this)))))
    (define/public (jm_setVersionSelector_1 _versionSelector)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_versionSelector this _versionSelector))))
    (define/public (jm_getVersionSelector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_versionSelector this)))))
    (define/public (jm_setType_1 _type)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _type))))
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_type this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_stringUtil JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.send _stringBuffer jm_append_1 " isOpenGL: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isOpenGL_0))
        (JR.send _stringBuffer jm_append_1 " VersionSelector: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.send this jm_getVersionSelector_0)))
        (JR.send _stringBuffer jm_append_1 " Type: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.send this jm_getType_0)))
        (JR.send _stringBuffer jm_append_1 " Image Color: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.send this jm_getImageColor_0)))
        (JR.send _stringBuffer jm_append_1 " Color: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.send this jm_getColor_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (OpenGLConfiguration.jclassValue) OpenGLConfiguration%)
(JR.registerType "OpenGLConfiguration" OpenGLConfiguration%)

(define OpenGLConfiguration.jcell_instance 'jnone)
(define (OpenGLConfiguration.jstatic_instance)
  (when (eq? OpenGLConfiguration.jcell_instance 'jnone) (set! OpenGLConfiguration.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  OpenGLConfiguration.jcell_instance)
(define (OpenGLConfiguration.jsetstatic_instance value) (set! OpenGLConfiguration.jcell_instance value))

(define (OpenGLConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_opengl this #f)
    (set-field! f_type this (JR.get-field f_OPENGL_AS_GAME_THREAD (OpenGLFeatureFactory.jm_getInstance_0)))
    (set-field! f_imageColor this (JR.get-field f_IMAGE_COLOR_DEPTH_4444 (OpenGLFeatureFactory.jm_getInstance_0)))
    (set-field! f_color this (JR.get-field f_IMAGE_COLOR_DEPTH_4444 (OpenGLFeatureFactory.jm_getInstance_0)))
    (set-field! f_versionSelector this (JR.get-field f_OPENGL_AUTO_SELECT (OpenGLFeatureFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn (void))))
(define (OpenGLConfiguration.jnew_0)
  (define this (new OpenGLConfiguration% [jclass "OpenGLConfiguration"]))
  (OpenGLConfiguration.jinit_0 this)
  this)

(define (OpenGLConfiguration.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (OpenGLConfiguration.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! OpenGLConfiguration.jcell_instance (OpenGLConfiguration.jnew_0))))
        (jreturn (OpenGLConfiguration.jstatic_instance)))))



