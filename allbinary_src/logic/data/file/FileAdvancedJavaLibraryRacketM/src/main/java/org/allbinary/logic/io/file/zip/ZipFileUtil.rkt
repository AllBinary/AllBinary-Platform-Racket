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
;; package org.allbinary.logic.io.file.zip

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/zip/ZipEntry.rkt"
  "../../../../../../java/util/zip/ZipInputStream.rkt"
  "../../../../../../java/util/zip/ZipOutputStream.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/AbFileInputStream.rkt" (AbFileInputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/AbFileOutputStream.rkt" (AbFileOutputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/DataOutputStreamFactory.rkt" (DataOutputStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ZipFileUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.zip.ZipFileUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_create_2 _outFilename _fileBasicArrayList)
    (let ([_zipFile JR.null][_outputStream JR.null][_streamUtil JR.null][_stringBuffer JR.null][_byteArray JR.null][_fileInputStream JR.null][_size JR.null][_current JR.null][_file JR.null][_i JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "create" _e)))])
            (set! _zipFile (AbFile.jm_createAbFile_1 _outFilename))
            (when (JR.send _zipFile jm_exists_0)
                (begin
                (JR.send _zipFile jm_delete_0)))
            (JR.send _zipFile jm_createNewFile_0)
            (set! _outputStream (ZipOutputStream.jnew_1 (AbFileOutputStream.jm_createFromAbFile_1 _zipFile)))
            (set! _streamUtil (StreamUtil.jm_getInstance_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _byteArray (JR.newTypedArray #\B 0 16384))
            (set! _fileInputStream JR.null)
            (set! _size (JR.send _fileBasicArrayList jm_size_0))
            (set! _current 0)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _file (JR.send _fileBasicArrayList jm_get_1 _i))
                (if (JR.send _file jm_isDirectory_0)
                    (begin
                    (void))
                    (when (JR.send _file jm_isFile_0)
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_appendint_1 _current)
                    (JR.send _stringBuffer jm_append_1 " Creating Zip File Entry: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getPath_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "create()")
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Skipping File (Probably Local): " (JR.send _file jm_getPath_0)) this "create()")))])
                        (set! _fileInputStream (AbFileInputStream.jm_createFromAbFile_1 _file))
                        (JR.send _outputStream jm_putNextEntry_1 (ZipEntry.jnew_1 (JR.send _file jm_getPath_0)))
                        (JR.send _streamUtil jm_get_3 _fileInputStream _outputStream _byteArray)
                        (JR.send _outputStream jm_closeEntry_0)
                        (JR.send _streamUtil jm_close_1 _fileInputStream)))))
                (set! _current (JR.i32 (+ _current 1))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.send _streamUtil jm_close_1 _outputStream)))))
    (define/public (jm_unzip_3 _path _zipFile _fileName)
    (let ([_buffer JR.null][_inputStream JR.null][_zipEntry JR.null][_stringBuffer JR.null][_fileUtil JR.null][_entryName JR.null][_entryFile JR.null][_dataOutputStream JR.null])
      (let/ec jreturn
        (set! _buffer (JR.newTypedArray #\B 0 16384))
        (set! _inputStream JR.null)
        (dynamic-wind void (lambda () (begin
            (set! _inputStream (ZipInputStream.jnew_1 (AbFileInputStream.jm_createFromAbFile_1 _zipFile)))
            (set! _zipEntry JR.null)
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _fileUtil (FileUtil.jm_getInstance_0))
            (let/ec jbreak (let jloop () (when (not (JR.null? (let ([jvalue (JR.send _inputStream jm_getNextEntry_0)]) (set! _zipEntry jvalue) jvalue)))
                    (let/ec jcontinue
                (set! _entryName (JR.send _zipEntry jm_getName_0))
                (if (JR.send _zipEntry jm_isDirectory_0)
                    (begin
                    (void))
                    (begin
                    (set! _entryFile (AbFile.jm_createAbFile_1 (JR.concat _path _entryName)))
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 "ZipEntry Name: ")
                    (JR.send _stringBuffer jm_append_1 _entryName)
                    (JR.send _stringBuffer jm_append_1 " isFile: ")
                    (JR.send _stringBuffer jm_appendboolean_1 (JR.send _entryFile jm_isFile_0))
                    (JR.send _stringBuffer jm_append_1 " isDirectory: ")
                    (JR.send _stringBuffer jm_appendboolean_1 (JR.send _entryFile jm_isDirectory_0))
                    (JR.send _stringBuffer jm_append_1 " getParent: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _entryFile jm_getParent_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "unzip")
                    (set! _dataOutputStream (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _entryFile))
                    (JR.send _fileUtil jm_write_3 _inputStream _dataOutputStream _buffer)))
                (JR.send _inputStream jm_closeEntry_0)) (jloop))))))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _inputStream))))))))
(define (ZipFileUtil.jclassValue) ZipFileUtil%)
(JR.registerType "ZipFileUtil" ZipFileUtil%)

(define ZipFileUtil.jcell_instance 'jnone)
(define (ZipFileUtil.jstatic_instance)
  (when (eq? ZipFileUtil.jcell_instance 'jnone) (set! ZipFileUtil.jcell_instance (ZipFileUtil.jnew_0)))
  ZipFileUtil.jcell_instance)
(define (ZipFileUtil.jsetstatic_instance value) (set! ZipFileUtil.jcell_instance value))

(define (ZipFileUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (ZipFileUtil.jnew_0)
  (define this (new ZipFileUtil% [jclass "ZipFileUtil"]))
  (ZipFileUtil.jinit_0 this)
  this)

(define (ZipFileUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ZipFileUtil.jstatic_instance)))))



