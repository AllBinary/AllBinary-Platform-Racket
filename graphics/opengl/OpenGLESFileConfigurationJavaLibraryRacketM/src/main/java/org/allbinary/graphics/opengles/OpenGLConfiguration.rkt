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
  "../../../../java/io/Closeable.rkt"
  "../../../../java/io/DataInputStream.rkt"
  "../../../../java/io/InputStream.rkt"
  "../../../../java/io/OutputStream.rkt")
(lazy-require ["../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/AbDataOutputStream.rkt" (AbDataOutputStream.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/io/FileStreamFactory.rkt" (FileStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FileFactory.rkt" (FileFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener.rkt" (ChangedGameFeatureListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/MainFeatureFactory.rkt" (MainFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/NullCloseable.rkt" (NullCloseable.jstatic_NULL_CLOSEABLE)])
(lazy-require ["./OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define OpenGLConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLConfiguration")
    (field [f_logUtil JR.null])
    (field [f_FILE JR.null])
    (field [f_commonStrings JR.null])
    (field [f_tsUtil JR.null])
    (field [f_opengl #f])
    (field [f_type JR.null])
    (field [f_imageColor JR.null])
    (field [f_color JR.null])
    (field [f_versionSelector JR.null])
    (define/public (jm_read_0)
    (let ([_openGLFeatureFactory JR.null][_fileInputStreamFactory JR.null][_fileInputStream JR.null][_dataInputStream JR.null][_openGLValue JR.null][_version JR.null][_type JR.null][_imageColor JR.null][_color JR.null])
      (let/ec jreturn
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (set! _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
        (set! _fileInputStream (JR.send _fileInputStreamFactory jm_getFileInputStreamInstance_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_FILE this)))
        (set! _dataInputStream (DataInputStream.jnew_1 _fileInputStream))
        (set! _openGLValue (JR.send _dataInputStream jm_readInt_0))
        (if (= _openGLValue 0)
            (begin
            (JR.send this jm_setOpenGL_1 #f))
            (if (= _openGLValue 1)
            (begin
            (JR.send this jm_setOpenGL_1 #t))
            (begin
            (raise (JR.newException "Exception" "Invalid OpenGL Setting")))))
        (set! _version (JR.send _dataInputStream jm_readUTF_0))
        (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _version (JR.send (JR.get-field f_OPENGL_AUTO_SELECT _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setVersionSelector_1 (JR.get-field f_OPENGL_AUTO_SELECT _openGLFeatureFactory)))
            (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _version (JR.send (JR.get-field f_OPENGL_MINIMUM _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setVersionSelector_1 (JR.get-field f_OPENGL_MINIMUM _openGLFeatureFactory)))
            (begin
            (raise (JR.newException "Exception" (JR.concat "OpenGLConfiguration: Error reading version selector: " _version))))))
        (set! _type (JR.send _dataInputStream jm_readUTF_0))
        (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _type (JR.send (JR.get-field f_OPENGL_AS_GAME_THREAD _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setType_1 (JR.get-field f_OPENGL_AS_GAME_THREAD _openGLFeatureFactory)))
            (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _type (JR.send (JR.get-field f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setType_1 (JR.get-field f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS _openGLFeatureFactory)))
            (begin
            (raise (JR.newException "Exception" "OpenGLConfiguration: Error reading image color")))))
        (set! _imageColor (JR.send _dataInputStream jm_readUTF_0))
        (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _imageColor (JR.send (JR.get-field f_IMAGE_COLOR_DEPTH_4444 _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setImageColor_1 (JR.get-field f_IMAGE_COLOR_DEPTH_4444 _openGLFeatureFactory)))
            (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _imageColor (JR.send (JR.get-field f_IMAGE_COLOR_DEPTH_4444 _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setImageColor_1 (JR.get-field f_IMAGE_COLOR_DEPTH_4444 _openGLFeatureFactory)))
            (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _imageColor (JR.send (JR.get-field f_IMAGE_COLOR_DEPTH_4444 _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setImageColor_1 (JR.get-field f_IMAGE_COLOR_DEPTH_4444 _openGLFeatureFactory)))
            (begin
            (raise (JR.newException "Exception" (JR.concat "OpenGLConfiguration: Error reading image color: " _imageColor)))))))
        (set! _color (JR.send _dataInputStream jm_readUTF_0))
        (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _color (JR.send (JR.get-field f_OPENGL_COLOR_DEPTH_4444 _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setColor_1 (JR.get-field f_OPENGL_COLOR_DEPTH_4444 _openGLFeatureFactory)))
            (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _color (JR.send (JR.get-field f_OPENGL_COLOR_DEPTH_565 _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setColor_1 (JR.get-field f_OPENGL_COLOR_DEPTH_565 _openGLFeatureFactory)))
            (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _color (JR.send (JR.get-field f_OPENGL_COLOR_DEPTH_8888 _openGLFeatureFactory) jm_getName_0)) 0)
            (begin
            (JR.send this jm_setColor_1 (JR.get-field f_OPENGL_COLOR_DEPTH_8888 _openGLFeatureFactory)))
            (begin
            (raise (JR.newException "Exception" (JR.concat "OpenGLConfiguration: Error reading color: " _color)))))))
        (PreLogUtil.jm_put_3 (JR.concat "Read Configuration: " (JR.send this jm_toString_0)) this "read"))))
    (define/public (jm_write_0)
    (let ([_closeable JR.null][_fileInputStreamFactory JR.null][_fileOutputStream JR.null][_dataOutputStream JR.null])
      (let/ec jreturn
        (set! _closeable (NullCloseable.jstatic_NULL_CLOSEABLE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (PreLogUtil.jm_put_3 (JR.concat "Write Configuration: " (JR.send this jm_toString_0)) this "write")
            (set! _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
            (set! _fileOutputStream (JR.send _fileInputStreamFactory jm_getFileOutputStreamInstance_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_FILE this)))
            (set! _dataOutputStream (AbDataOutputStream.jnew_1 _fileOutputStream))
            (set! _closeable _dataOutputStream)
            (if (JR.send this jm_isOpenGL_0)
                (begin
                (JR.send _dataOutputStream jm_writeInt_1 1))
                (begin
                (JR.send _dataOutputStream jm_writeInt_1 0)))
            (JR.send _dataOutputStream jm_writeUTF_1 (JR.send (JR.send this jm_getVersionSelector_0) jm_getName_0))
            (JR.send _dataOutputStream jm_writeUTF_1 (JR.send (JR.send this jm_getType_0) jm_getName_0))
            (JR.send _dataOutputStream jm_writeUTF_1 (JR.send (JR.send this jm_getImageColor_0) jm_getName_0))
            (JR.send _dataOutputStream jm_writeUTF_1 (JR.send (JR.send this jm_getColor_0) jm_getName_0))
            (JR.send _dataOutputStream jm_flush_0)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _closeable))))))
    (define/public (jm_init_0)
    (let ([_features JR.null][_openGLFeatureFactory JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (JR.send (ChangedGameFeatureListener.jm_getInstance_0) jm_isChangedFeature_1 (JR.get-field f_STATIC (MainFeatureFactory.jm_getInstance_0)))
            (begin
            (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
            (if (JR.send this jm_isOpenGL_0)
                (begin
                (if (or (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory))) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)))
                    (begin
                    (when (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0))))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Turning on OpenGL as Default" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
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
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)" this (JR.get-field f_INIT (JR.get-field f_commonStrings this))))))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "OpenGL is Off" this (JR.get-field f_INIT (JR.get-field f_commonStrings this))))))
            (begin
            (when (and (JR.send this jm_isOpenGL_0) (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))))
                (begin
                (PreLogUtil.jm_put_3 "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))))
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
            (set! _modified #t)))
        (when _modified
            (begin
            (JR.send this jm_write_0))))))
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
    (set-field! f_FILE this "OpenGLConfiguration.dat")
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (set-field! f_opengl this #f)
    (set-field! f_type this (JR.get-field f_OPENGL_AS_GAME_THREAD (OpenGLFeatureFactory.jm_getInstance_0)))
    (set-field! f_imageColor this (JR.get-field f_IMAGE_COLOR_DEPTH_4444 (OpenGLFeatureFactory.jm_getInstance_0)))
    (set-field! f_color this (JR.get-field f_IMAGE_COLOR_DEPTH_4444 (OpenGLFeatureFactory.jm_getInstance_0)))
    (set-field! f_versionSelector this (JR.get-field f_OPENGL_AUTO_SELECT (OpenGLFeatureFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (if (JR.send (FileFactory.jm_getInstance_0) jm_isFile_1 (JR.get-field f_FILE this))
                (begin
                (JR.send this jm_read_0))
                (begin
                (JR.send this jm_write_0)))))))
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



