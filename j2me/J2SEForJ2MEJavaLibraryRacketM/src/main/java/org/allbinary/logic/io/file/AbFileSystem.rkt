#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
;; package org.allbinary.logic.io.file

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/File.rkt"
  "../../../../../java/io/FileInputStream.rkt"
  "../../../../../java/io/InputStream.rkt"
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

;J2SEForJ2ME
(define AbFileSystem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.AbFileSystem")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_isDirectoryOrFile_1 _path)
    (let ([_file JR.null])
      (let/ec jreturn
        (set! _file (File.jnew_1 _path))
        (jreturn (or (JR.send _file jm_isDirectory_0) (JR.send _file jm_isFile_0))))))
    (define/public (jm_isDirectory_1 _path)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (File.jnew_1 _path) jm_isDirectory_0)))))
    (define/public (jm_getFilesAsStringArrayForPath_1 _currentDirPath)
    (let ([_file JR.null])
      (let/ec jreturn
        (set! _file (File.jnew_1 _currentDirPath))
        (if (JR.send _file jm_exists_0)
            (begin
            (jreturn (JR.send _file jm_list_0)))
            (begin
            (jreturn (JR.send (StringUtil.jm_getInstance_0) jm_getArrayInstance_0)))))))
    (define/public (jm_readAsString_1 _fileName)
    (let ([_bytes JR.null])
      (let/ec jreturn
        (set! _bytes (JR.newTypedArray #\B 0 1000000))
        (jreturn (JR.send this jm_readAsString_2 _fileName _bytes)))))
    (define/public (jm_readAsString_2 _fileName _bytes)
    (let ([_closeable JR.null][_idFile JR.null][_size JR.null])
      (let/ec jreturn
        (set! _closeable (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "readAsString" _e)))])
            (set! _idFile (FileInputStream.jnew_1 _fileName))
            (set! _closeable _idFile)
            (set! _size (JR.send _idFile jm_read_1 _bytes))
            (when (> _size 0)
                (begin
                (jreturn (JR.fromChars _bytes 0 _size))))))
            (lambda ()
            (JR.send this jm_close_1 _closeable)))
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_close_1 _closeable)
    (let ([_inputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CLOSE (JR.get-field f_commonStrings this)) _e)
            (jreturn #f)))])
            (when (not (JR.null? _closeable))
                (begin
                (set! _inputStream _closeable)
                (JR.send _inputStream jm_close_0)))
            (jreturn #t)))))))
(define (AbFileSystem.jclassValue) AbFileSystem%)
(JR.registerType "AbFileSystem" AbFileSystem%)

(define AbFileSystem.jcell_instance 'jnone)
(define (AbFileSystem.jstatic_instance)
  (when (eq? AbFileSystem.jcell_instance 'jnone) (set! AbFileSystem.jcell_instance (AbFileSystem.jnew_0)))
  AbFileSystem.jcell_instance)
(define (AbFileSystem.jsetstatic_instance value) (set! AbFileSystem.jcell_instance value))

(define (AbFileSystem.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (AbFileSystem.jnew_0)
  (define this (new AbFileSystem% [jclass "AbFileSystem"]))
  (AbFileSystem.jinit_0 this)
  this)

(define (AbFileSystem.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileSystem.jstatic_instance)))))

(define (AbFileSystem.jm_main_1 _args)
    (let ([_isDirectory JR.null])
      (let/ec jreturn
        (set! _isDirectory (JR.send (AbFileSystem.jm_getInstance_0) jm_isDirectory_1 "c:"))
        (JR.println (JR.concat "isDirectory: " (JR.boolean _isDirectory))))))



