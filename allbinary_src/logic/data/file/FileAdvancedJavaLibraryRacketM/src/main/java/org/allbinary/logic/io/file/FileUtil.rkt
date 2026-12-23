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
;; package org.allbinary.logic.io.file

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/InputStream.rkt"
  "../../../../../java/io/OutputStream.rkt"
  "../../../../../java/io/File.rkt")
(lazy-require ["../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbDataOutputStream.rkt" (AbDataOutputStream.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbFileInputStream.rkt" (AbFileInputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbFileLocalInputStream.rkt" (AbFileLocalInputStream.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbIOSystem.rkt" (AbIOSystem.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/DataOutputStreamFactory.rkt" (DataOutputStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/FileStreamFactory.rkt" (FileStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./AbFile.rkt" (AbFile.jm_createAbFilePathAndName_2 AbFile.jm_createAbFileFromAbPath_1 AbFile.jm_createAbFileWithChild_2)])
(lazy-require ["./FilePathData.rkt" (FilePathData.jm_getInstance_0)])
(lazy-require ["./FileWrapperUtil.rkt" (FileWrapperUtil.jm_wrapFiles_1)])
(lazy-require ["./FileUtil2.rkt" (FileUtil2.jm_getInstance_0)])
(provide (all-defined-out))

;data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
(define FileUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.FileUtil")
    (field [f_logUtil JR.null])
    (field [f_directory JR.null])
    (field [f_logConfigTypeFactory JR.null])
    (field [f_commonStrings JR.null])
    (field [f_streamUtil JR.null])
    (field [f_WRITE_LABEL JR.null])
    (field [f_DATA_LABEL JR.null])
    (field [f_WRITE_METHOD JR.null])
    (define/public (jm_write_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)))
         ((lambda (_filePath _string)
    (let ([_dataOutputStream JR.null][_fileInputStreamFactory JR.null][_fileOutputStream JR.null])
      (let/ec jreturn
        (set! _dataOutputStream JR.null)
        (dynamic-wind void (lambda () (begin
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_WRITE_LABEL this)) jm_append_1 _filePath) jm_append_1 (JR.get-field f_DATA_LABEL this)) jm_append_1 _string) jm_toString_0) this (JR.get-field f_WRITE_METHOD this))
            (set! _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
            (set! _fileOutputStream (JR.send _fileInputStreamFactory jm_getFileOutputStreamInstance_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _filePath))
            (set! _dataOutputStream (AbDataOutputStream.jnew_1 _fileOutputStream))
            (JR.send _dataOutputStream jm_write_3 (JR.getBytes _string) 0 (string-length _string))
            (JR.send _dataOutputStream jm_flush_0)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _dataOutputStream)))))) jp1 jp2)]
        [(and (JR.namedInstance? jp1 "InputStream") (JR.namedInstance? jp2 "AbFile"))
         ((lambda (_inputStream _file)
    (let ([_dataOutputStream JR.null])
      (let/ec jreturn
        (set! _dataOutputStream (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _file))
        (JR.send this jm_write_2 _inputStream _dataOutputStream)))) jp1 jp2)]
        [else
         ((lambda (_inputStream _dataOutputStream)
    (let ()
      (let/ec jreturn
        (dynamic-wind void (lambda () (begin
            (set! _dataOutputStream (JR.send (StreamUtil.jm_getInstance_0) jm_get_3 _inputStream _dataOutputStream (JR.newTypedArray #\B 0 16384)))
            (JR.send _dataOutputStream jm_flush_0)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _dataOutputStream)))))) jp1 jp2)]))
    (define/public (jm_write_3 _inputStream _dataOutputStream _buffer)
    (let ()
      (let/ec jreturn
        (dynamic-wind void (lambda () (begin
            (set! _dataOutputStream (JR.send (StreamUtil.jm_getInstance_0) jm_get_3 _inputStream _dataOutputStream _buffer))
            (JR.send _dataOutputStream jm_flush_0)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _dataOutputStream))))))
    (define/public (jm_copy_2 jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "AbFileInputStream") (JR.namedInstance? jp2 "AbDataOutputStream"))
         ((lambda (_dataInputStream _dataOutputStream)
    (let ()
      (let/ec jreturn
        (dynamic-wind void (lambda () (begin
            (set! _dataOutputStream (JR.send (StreamUtil.jm_getInstance_0) jm_get_3 _dataInputStream _dataOutputStream (JR.newTypedArray #\B 0 16384)))
            (JR.send _dataOutputStream jm_flush_0)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _dataOutputStream)
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _dataInputStream)))))) jp1 jp2)]
        [else
         ((lambda (_fromAbPath _to)
    (let ([_COPY JR.null][_stringBuffer JR.null][_fromLocationFile JR.null][_toLocationFile JR.null][_fileArray JR.null][_file JR.null][_aFile JR.null][_index JR.null])
      (let/ec jreturn
        (set! _COPY "copy")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILEERROR (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Error Copying fromAbPath: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fromAbPath jm_toString_0))
                (JR.send _stringBuffer jm_append_1 " to: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _to jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) _COPY _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Copying AbPaths from: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fromAbPath jm_toString_0))
                (JR.send _stringBuffer jm_append_1 " to: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _to jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) _COPY)))
            (when (JR.null? _fromAbPath)
                (begin
                (raise (JR.newException "Exception" "Cannot Copy From A Null Location"))))
            (when (JR.null? _to)
                (begin
                (raise (JR.newException "Exception" "Cannot Copy To A Null Location"))))
            (set! _fromLocationFile (AbFile.jm_createAbFileFromAbPath_1 _fromAbPath))
            (set! _toLocationFile (AbFile.jm_createAbFileFromAbPath_1 _to))
            (if (JR.send _fromLocationFile jm_isFile_0)
                (begin
                (if (JR.send _toLocationFile jm_isDirectory_0)
                    (begin
                    (set! _file (AbFile.jm_createAbFileWithChild_2 _toLocationFile (JR.send _fromLocationFile jm_getName_0)))
                    (JR.send this jm_copyFile_2 _fromLocationFile _file)
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 "Copied file=")
                        (JR.send _stringBuffer jm_append_1 (JR.send _fromLocationFile jm_getName_0))
                        (JR.send _stringBuffer jm_append_1 " from: ")
                        (JR.send _stringBuffer jm_append_1 (JR.send _fromLocationFile jm_getPath_0))
                        (JR.send _stringBuffer jm_append_1 " to: ")
                        (JR.send _stringBuffer jm_append_1 (JR.send _toLocationFile jm_getPath_0))
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) _COPY))))
                    (begin
                    (JR.send this jm_copyFile_2 _fromLocationFile _toLocationFile)
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 "Copied file with new name ")
                        (JR.send _stringBuffer jm_append_1 " from: ")
                        (JR.send _stringBuffer jm_append_1 (JR.send _fromLocationFile jm_getPath_0))
                        (JR.send _stringBuffer jm_append_1 " to: ")
                        (JR.send _stringBuffer jm_append_1 (JR.send _toLocationFile jm_getPath_0))
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) _COPY))))))
                (when (and (JR.send _fromLocationFile jm_isDirectory_0) (JR.send _toLocationFile jm_isDirectory_0))
                (begin
                (if (eq? (JR.valueCall (JR.send _fromAbPath jm_toFileSystemString_0) 'jm_charAt_1 (JR.i32 (- (JR.valueCall (JR.send _fromAbPath jm_toFileSystemString_0) 'jm_length_0) 1))) (File.jstatic_separatorChar))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Copying subdirectories" (FileUtil.jm_getInstance_0) _COPY)))
                    (set! _fileArray (FileWrapperUtil.jm_wrapFiles_1 (JR.send _fromLocationFile jm_listFiles_0)))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index (JR.length _fileArray))
                            (let/ec jcontinue
                        (set! _file (vector-ref _fileArray _index))
                        (if (JR.send _file jm_isFile_0)
                            (begin
                            (set! _aFile (AbFile.jm_createAbFileWithChild_2 _toLocationFile (JR.send _file jm_getName_0)))
                            (JR.send this jm_copyFile_2 _file _aFile))
                            (if (JR.send _file jm_isDirectory_0)
                            (begin
                            (JR.send this jm_copyDirectory_2 _file _toLocationFile))
                            (begin
                            (raise (JR.newException "Exception" "File Copy Error"))))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Copied subdirectories" (FileUtil.jm_getInstance_0) _COPY))))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Copyinhg directory" (FileUtil.jm_getInstance_0) _COPY)))
                    (JR.send this jm_copyDirectory_2 _fromLocationFile _toLocationFile)
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Copied directory" (FileUtil.jm_getInstance_0) _COPY))))))))
            (jreturn #t))))) jp1 jp2)]))
    (define/public (jm_fixPath_4 _file _path _realPath _cloud)
    (let ([_beginIndex JR.null][_endIndex JR.null][_fixedPathString JR.null][_fixedPath JR.null][_string JR.null][_outPath JR.null])
      (let/ec jreturn
        (set! _beginIndex (JR.i32 (+ (JR.send (JR.send _file jm_getPath_0) jm_indexOf_1 _cloud) (string-length _cloud))))
        (set! _endIndex (JR.send (JR.send _file jm_getPath_0) jm_indexOf_1 (JR.send _file jm_getName_0)))
        (set! _fixedPathString (JR.concat (JR.send _realPath jm_toFileSystemString_0) (JR.send (JR.send _file jm_getPath_0) jm_substring_2 _beginIndex _endIndex)))
        (set! _fixedPath (AbPath.jnew_2 _fixedPathString (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.send (JR.get-field f_directory this) jm_create_1 _fixedPath)
        (set! _string (JR.send _fixedPath jm_toFileSystemString_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _string this "fixPath")))
        (set! _outPath (AbPath.jnew_2 _string (JR.send _file jm_getName_0)))
        (jreturn _outPath))))
    (define/public (jm_copyToCloud_4 jp1 jp2 jp3 jp4)
      (cond
        [(and (JR.namedInstance? jp1 "AbFile") (JR.namedInstance? jp2 "AbPath") (JR.namedInstance? jp3 "AbPath") (or (JR.null? jp4) (string? jp4)))
         ((lambda (_file _path _realPath _cloud)
    (let ()
      (let/ec jreturn
        (JR.send this jm_copyToCloud_6 _file _path _realPath _cloud #f #f)))) jp1 jp2 jp3 jp4)]
        [else
         ((lambda (_file _outFile _overwriteNewer _overwriteAll)
    (let ([_stringBuffer JR.null][_dataOutputStream JR.null][_fileInputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILEERROR (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Error Copying File File: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _file jm_toString_0))
                (JR.send _stringBuffer jm_append_1 " to cloud.")
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyToCloud" _e)))
            (raise _e)))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (if (not (JR.send this jm_copyPrepare_4 _file _outFile _overwriteNewer _overwriteAll))
                (begin
                (jreturn (void)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 "Out File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _outFile jm_getPath_0))
                    (JR.send _stringBuffer jm_append_1 " In File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getPath_0))
                    (JR.send _stringBuffer jm_append_1 " to cloud.")
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyToCloud")))))
            (set! _dataOutputStream (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _outFile))
            (set! _fileInputStream (AbFileLocalInputStream.jnew_1 _file))
            (JR.send this jm_copy_2 _fileInputStream _dataOutputStream))))) jp1 jp2 jp3 jp4)]))
    (define/public (jm_copyToCloud_6 _file _path _realPath _cloud _overwriteNewer _overwriteAll)
    (let ([_outPath JR.null][_outFile JR.null][_stringBuffer JR.null][_dataOutputStream JR.null][_fileInputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILEERROR (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Error Copying File File: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _file jm_toString_0))
                (JR.send _stringBuffer jm_append_1 " to cloud.")
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyToCloud" _e)))
            (raise _e)))])
            (set! _outPath (JR.send this jm_fixPath_4 _file _path _realPath _cloud))
            (set! _outFile (AbFile.jm_createAbFileFromAbPath_1 _outPath))
            (if (not (JR.send this jm_copyPrepare_4 _file _outFile _overwriteNewer _overwriteAll))
                (begin
                (jreturn (void)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "Out File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _outFile jm_getPath_0))
                    (JR.send _stringBuffer jm_append_1 " In File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getPath_0))
                    (JR.send _stringBuffer jm_append_1 " to cloud.")
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyToCloud")))))
            (set! _dataOutputStream (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _outFile))
            (set! _fileInputStream (AbFileLocalInputStream.jnew_1 _file))
            (JR.send this jm_copy_2 _fileInputStream _dataOutputStream)))))
    (define/public (jm_copyToCloud_2 _file _outFile)
    (let ()
      (let/ec jreturn
        (JR.send this jm_copyToCloud_4 _file _outFile #f #f))))
    (define/public (jm_copyPrepare_4 _fromFile _toFile _overwriteNewer _overwriteAll)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (if (JR.send _toFile jm_exists_0)
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (if _overwriteAll
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 "Overwriting File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _toFile jm_getPath_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyFile")))
                (JR.send _toFile jm_delete_0)
                (JR.send _toFile jm_createNewFile_0))
                (if (and (< (JR.send _toFile jm_lastModified_0) (JR.send _fromFile jm_lastModified_0)) _overwriteNewer)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 "Newer by: ")
                    (JR.send _stringBuffer jm_appendlong_1 (JR.i64 (- (JR.send _fromFile jm_lastModified_0) (JR.send _toFile jm_lastModified_0))))
                    (JR.send _stringBuffer jm_append_1 "ms ")
                    (JR.send _stringBuffer jm_append_1 "Copying File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _toFile jm_getPath_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyFile")))
                (JR.send _toFile jm_delete_0)
                (JR.send _toFile jm_createNewFile_0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 "File Already Exists")
                    (if _overwriteNewer
                        (begin
                        (JR.send _stringBuffer jm_append_1 " And Is Not Older"))
                        (begin
                        (JR.send _stringBuffer jm_append_1 " And Not A In Overwrite Mode")))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_COLON_SEP (CommonLabels.jm_getInstance_0)))
                    (JR.send _stringBuffer jm_append_1 (JR.send _toFile jm_getPath_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyFile")))
                (jreturn #f)))))
            (begin
            (JR.send _toFile jm_createNewFile_0)))
        (jreturn #t))))
    (define/public (jm_copyFile_2 _fromFile _toFile)
    (let ()
      (let/ec jreturn
        (JR.send this jm_copyFile_4 _fromFile _toFile #f #f))))
    (define/public (jm_copyFile_4 _fromFile _toFile _overwriteNewer _overwriteAll)
    (let ([_stringBuffer JR.null][_dataOutputStream JR.null][_fileInputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILEERROR (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Error Copying File fromFile: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fromFile jm_toString_0))
                (JR.send _stringBuffer jm_append_1 " to: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _toFile jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyFile" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Copying ")
                (JR.send _stringBuffer jm_appendlong_1 (JR.valueCall _fromFile 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 " bytes from File: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fromFile jm_getPath_0))
                (JR.send _stringBuffer jm_append_1 " to: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _toFile jm_getPath_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyFile")))
            (when (not (JR.send this jm_copyPrepare_4 _fromFile _toFile _overwriteNewer _overwriteAll))
                (begin
                (jreturn (void))))
            (set! _dataOutputStream (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _toFile))
            (set! _fileInputStream (AbFileInputStream.jm_createFromAbFile_1 _fromFile))
            (JR.send this jm_copy_2 _fileInputStream _dataOutputStream)))))
    (define/public (jm_copyDirectoryPortion_6 _fromDirectoryAbPath _toDirectoryAbPath _overwriteNewer _overwriteAll _current _total)
    (let ([_file JR.null][_fileList JR.null][_size JR.null][_stringBuffer JR.null][_portion JR.null][_start JR.null][_end JR.null][_nextFile JR.null][_path JR.null][_beginIndex JR.null][_newPath JR.null][_toFile JR.null][_index JR.null])
      (let/ec jreturn
        (set! _file (AbFile.jm_createAbFileFromAbPath_1 _fromDirectoryAbPath))
        (when (not (JR.send _file jm_isDirectory_0))
            (begin
            (raise (JR.newException "Exception" (JR.concat "Not a directory: " (JR.send _file jm_getPath_0))))))
        (set! _fileList (JR.send (JR.get-field f_directory this) jm_search_2 _file #t))
        (set! _size (JR.send _fileList jm_size_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Searched: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getPath_0))
        (JR.send _stringBuffer jm_append_1 " Total: ")
        (JR.send _stringBuffer jm_appendint_1 _size)
        (set! _portion (JR.i32 (+ (JR.idiv _size _total) 1)))
        (set! _start (JR.i32 (* _portion _current)))
        (set! _end (JR.i32 (+ _start _portion)))
        (when (> _end _size)
            (begin
            (set! _end _size)))
        (JR.send _stringBuffer jm_append_1 " Section: ")
        (JR.send _stringBuffer jm_appendint_1 _start)
        (JR.send _stringBuffer jm_append_1 " - ")
        (JR.send _stringBuffer jm_appendint_1 _end)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copySomeFilesToDirectory()")))
        (set! _nextFile JR.null)
        (begin
            (set! _index _start)
            (let/ec jbreak (let jloop () (when (< _index _end)
                (let/ec jcontinue
            (set! _nextFile (JR.send _fileList jm_get_1 _index))
            (if (JR.send _nextFile jm_isDirectory_0)
                (begin
                (void))
                (begin
                (set! _path (JR.send (AbPath.jnew_2 (JR.send _nextFile jm_getPath_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) jm_getPath_0))
                (set! _beginIndex (JR.valueCall (JR.send _fromDirectoryAbPath jm_getPath_0) 'jm_length_0))
                (when (< (JR.indexOf _path (URLGLOBALS.jm_getWebappPath_0)) 0)
                    (begin
                    (set! _beginIndex (JR.i32 (- _beginIndex (JR.valueCall (JR.send (AbPath.jnew_2 (URLGLOBALS.jm_getWebappPath_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) jm_getPath_0) 'jm_length_0))))))
                (set! _newPath (JR.concat (JR.send _toDirectoryAbPath jm_toFileSystemString_0) (JR.substring _path _beginIndex)))
                (set! _toFile (AbFile.jm_createAbFileFromAbPath_1 (AbPath.jnew_2 _newPath (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
                (JR.send this jm_copyFile_4 _nextFile _toFile _overwriteNewer _overwriteAll))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_copyDirectory_2 _fromFile _to)
    (let ([_stringBuffer JR.null][_newDirectory JR.null][_newDirectoryAbPath JR.null][_fileArray JR.null][_size JR.null][_file JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILEERROR (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Error Copying Directory fromFile: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fromFile jm_toString_0))
                (JR.send _stringBuffer jm_append_1 " to: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _to jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyDirectory" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Copying Directory from: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fromFile jm_getPath_0))
                (JR.send _stringBuffer jm_append_1 " to: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _to jm_getPath_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyDirectory")))
            (set! _newDirectory (FileUtil.jm_getNewDirectory_1 _fromFile))
            (set! _newDirectoryAbPath (AbPath.jnew_2 (JR.concat (JR.concat (JR.send _to jm_getPath_0) (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))) _newDirectory) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (when (not (JR.send (JR.get-field f_directory this) jm_create_1 _newDirectoryAbPath))
                (begin
                (raise (JR.newException "Exception" (JR.concat "Failed to create directory: " (JR.str _newDirectoryAbPath))))))
            (set! _fileArray (FileWrapperUtil.jm_wrapFiles_1 (JR.send _fromFile jm_listFiles_0)))
            (set! _size (JR.length _fileArray))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FILE (JR.get-field f_logConfigTypeFactory this)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Copying ")
                (JR.send _stringBuffer jm_appendint_1 _size)
                (JR.send _stringBuffer jm_append_1 " files from: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fromFile jm_getPath_0))
                (JR.send _stringBuffer jm_append_1 " to: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _to jm_getPath_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) (FileUtil.jm_getInstance_0) "copyDirectory")))
            (set! _file JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _file (vector-ref _fileArray _index))
                (if (JR.send _file jm_isFile_0)
                    (begin
                    (JR.send this jm_copyFile_2 _file (AbFile.jm_createAbFilePathAndName_2 (JR.send _newDirectoryAbPath jm_toString_0) (JR.send _file jm_getName_0))))
                    (if (JR.send _file jm_isDirectory_0)
                    (begin
                    (JR.send this jm_copyDirectory_2 _file (AbFile.jm_createAbFileFromAbPath_1 _newDirectoryAbPath)))
                    (begin
                    (raise (JR.newException "Exception" "File Copy Error"))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))
    (define/public (jm_shouldSkip_2 _file _skipFiles)
    (let ([_size JR.null][_skipFile JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _skipFiles))
        (set! _skipFile JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _skipFile (vector-ref _skipFiles _index))
            (when (= (JR.send (JR.send _file jm_getPath_0) jm_compareTo_1 _skipFile) 0)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_loadFileAsList_3 _file _max _byteArray1)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (FileUtil2.jm_getInstance_0) jm_loadFileAsList_3 _file _max _byteArray1)))))))
(define (FileUtil.jclassValue) FileUtil%)
(JR.registerType "FileUtil" FileUtil%)

(define FileUtil.jcell_instance 'jnone)
(define (FileUtil.jstatic_instance)
  (when (eq? FileUtil.jcell_instance 'jnone) (set! FileUtil.jcell_instance (FileUtil.jnew_0)))
  FileUtil.jcell_instance)
(define (FileUtil.jsetstatic_instance value) (set! FileUtil.jcell_instance value))

(define (FileUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_directory this (Directory.jm_getInstance_0))
    (set-field! f_logConfigTypeFactory this (LogConfigTypeFactory.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_streamUtil this (StreamUtil.jm_getInstance_0))
    (set-field! f_WRITE_LABEL this "Write file: ")
    (set-field! f_DATA_LABEL this " data: ")
    (set-field! f_WRITE_METHOD this "write")
    (let ()
      (let/ec jreturn (void))))
(define (FileUtil.jnew_0)
  (define this (new FileUtil% [jclass "FileUtil"]))
  (FileUtil.jinit_0 this)
  this)

(define (FileUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileUtil.jstatic_instance)))))

(define (FileUtil.jm_getNewDirectory_1 _fromFile)
    (let ([_newDirectory JR.null][_separatorChar JR.null][_lastIndex JR.null])
      (let/ec jreturn
        (set! _newDirectory (JR.send _fromFile jm_getPath_0))
        (set! _separatorChar (JR.get-field f_PATH_START (FilePathData.jm_getInstance_0)))
        (when (JR.send (AbIOSystem.jm_getInstance_0) jm_isType_1 "com.vobject.appengine.java.io")
            (begin
            (set! _separatorChar (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))))
        (set! _lastIndex (JR.lastIndexOf _newDirectory _separatorChar))
        (when (>= _lastIndex (string-length _newDirectory))
            (begin
            (set! _newDirectory (JR.substring _newDirectory 0 (JR.i32 (- (string-length _newDirectory) 1))))
            (set! _lastIndex (JR.lastIndexOf _newDirectory _separatorChar))))
        (jreturn (JR.substring _newDirectory _lastIndex (string-length _newDirectory))))))



