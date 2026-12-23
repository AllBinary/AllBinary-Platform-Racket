#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.configuration

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/io/Closeable.rkt"
  "../../../java/io/InputStream.rkt"
  "../../../java/io/OutputStream.rkt")
(lazy-require ["../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/configuration/feature/MainFeatureFactory.rkt" (MainFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/AbDataInputStream.rkt" (AbDataInputStream.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/io/AbDataOutputStream.rkt" (AbDataOutputStream.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/io/FileStreamFactory.rkt" (FileStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/NullCloseable.rkt" (NullCloseable.jstatic_NULL_CLOSEABLE)])
(lazy-require ["../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/file/FileFactory.rkt" (FileFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ApplicationConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.configuration.ApplicationConfiguration")
    (field [f_logUtil JR.null])
    (field [f_fullscreen #f])
    (field [f_showTitleBar #f])
    (field [f_progressBarView #f])
    (field [f_FILE JR.null])
    (define/public (jm_read_0)
    (let ([_fileInputStreamFactory JR.null][_fileInputStream JR.null][_dataInputStream JR.null][_fullScreen JR.null][_progressBarView JR.null][_showTitleBar JR.null])
      (let/ec jreturn
        (set! _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
        (set! _fileInputStream (JR.send _fileInputStreamFactory jm_getFileInputStreamInstance_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_FILE this)))
        (set! _dataInputStream (AbDataInputStream.jnew_1 _fileInputStream))
        (set! _fullScreen (JR.send _dataInputStream jm_readInt_0))
        (if (= _fullScreen 0)
            (begin
            (JR.send this jm_setFullscreen_1 #f))
            (if (= _fullScreen 1)
            (begin
            (JR.send this jm_setFullscreen_1 #t))
            (begin
            (raise (JR.newException "Exception" "Invalid FullScreen ActivityConfiguration")))))
        (set! _progressBarView (JR.send _dataInputStream jm_readInt_0))
        (if (= _progressBarView 0)
            (begin
            (JR.send this jm_setProgressBarView_1 #f))
            (if (= _progressBarView 1)
            (begin
            (JR.send this jm_setProgressBarView_1 #t))
            (begin
            (raise (JR.newException "Exception" "Invalid ProgressBarView ActivityConfiguration")))))
        (set! _showTitleBar (JR.send _dataInputStream jm_readInt_0))
        (if (= _showTitleBar 0)
            (begin
            (JR.send this jm_setShowTitleBar_1 #f))
            (if (= _showTitleBar 1)
            (begin
            (JR.send this jm_setShowTitleBar_1 #t))
            (begin
            (raise (JR.newException "Exception" "Invalid ShowTitleBar ActivityConfiguration")))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Read Configuration: " (JR.send this jm_toString_0)) this "read"))))
    (define/public (jm_write_0)
    (let ([_closeable JR.null][_fileInputStreamFactory JR.null][_fileOutputStream JR.null][_dataOutputStream JR.null])
      (let/ec jreturn
        (set! _closeable (NullCloseable.jstatic_NULL_CLOSEABLE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Write Configuration: " (JR.send this jm_toString_0)) this "write")
            (set! _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
            (set! _fileOutputStream (JR.send _fileInputStreamFactory jm_getFileOutputStreamInstance_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_FILE this)))
            (set! _dataOutputStream (AbDataOutputStream.jnew_1 _fileOutputStream))
            (set! _closeable _dataOutputStream)
            (if (JR.send this jm_isFullscreen_0)
                (begin
                (JR.send _dataOutputStream jm_writeInt_1 1))
                (begin
                (JR.send _dataOutputStream jm_writeInt_1 0)))
            (if (JR.send this jm_isProgressBarView_0)
                (begin
                (JR.send _dataOutputStream jm_writeInt_1 1))
                (begin
                (JR.send _dataOutputStream jm_writeInt_1 0)))
            (if (JR.send this jm_isShowTitleBar_0)
                (begin
                (JR.send _dataOutputStream jm_writeInt_1 1))
                (begin
                (JR.send _dataOutputStream jm_writeInt_1 0)))
            (JR.send _dataOutputStream jm_flush_0)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _closeable))))))
    (define/public (jm_update_1 _gameFeature)
    (let ([_features JR.null])
      (let/ec jreturn
        (when (eq? _gameFeature (JR.get-field f_FULL_SCREEN (MainFeatureFactory.jm_getInstance_0)))
            (begin
            (set! _features (Features.jm_getInstance_0))
            (if (JR.send _features jm_isFeature_1 _gameFeature)
                (begin
                (when (not (JR.send this jm_isFullscreen_0))
                    (begin
                    (JR.send this jm_setFullscreen_1 #t)
                    (JR.send this jm_write_0))))
                (begin
                (when (JR.send this jm_isFullscreen_0)
                    (begin
                    (JR.send this jm_setFullscreen_1 #f)
                    (JR.send this jm_write_0))))))))))
    (define/public (jm_setFullscreen_1 _fullscreen)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fullscreen this _fullscreen))))
    (define/public (jm_isFullscreen_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_fullscreen this)))))
    (define/public (jm_setShowTitleBar_1 _showTitleBar)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_showTitleBar this _showTitleBar))))
    (define/public (jm_isShowTitleBar_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_showTitleBar this)))))
    (define/public (jm_setProgressBarView_1 _progressBarView)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_progressBarView this _progressBarView))))
    (define/public (jm_isProgressBarView_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_progressBarView this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "isFullscreen: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isFullscreen_0))
        (JR.send _stringBuffer jm_append_1 " isProgressBarView: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isProgressBarView_0))
        (JR.send _stringBuffer jm_append_1 " isShowTitleBar: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isShowTitleBar_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (ApplicationConfiguration.jclassValue) ApplicationConfiguration%)
(JR.registerType "ApplicationConfiguration" ApplicationConfiguration%)

(define ApplicationConfiguration.jcell_instance 'jnone)
(define (ApplicationConfiguration.jstatic_instance)
  (when (eq? ApplicationConfiguration.jcell_instance 'jnone) (set! ApplicationConfiguration.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  ApplicationConfiguration.jcell_instance)
(define (ApplicationConfiguration.jsetstatic_instance value) (set! ApplicationConfiguration.jcell_instance value))

(define (ApplicationConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_fullscreen this #t)
    (set-field! f_showTitleBar this #f)
    (set-field! f_progressBarView this #f)
    (set-field! f_FILE this "ReloadConfiguration.dat")
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings) _e)))])
            (if (JR.send (FileFactory.jm_getInstance_0) jm_isFile_1 (JR.get-field f_FILE this))
                (begin
                (JR.send this jm_read_0))
                (begin
                (JR.send this jm_write_0)))))))
(define (ApplicationConfiguration.jnew_0)
  (define this (new ApplicationConfiguration% [jclass "ApplicationConfiguration"]))
  (ApplicationConfiguration.jinit_0 this)
  this)

(define (ApplicationConfiguration.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (ApplicationConfiguration.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! ApplicationConfiguration.jcell_instance (ApplicationConfiguration.jnew_0))))
        (jreturn (ApplicationConfiguration.jstatic_instance)))))



