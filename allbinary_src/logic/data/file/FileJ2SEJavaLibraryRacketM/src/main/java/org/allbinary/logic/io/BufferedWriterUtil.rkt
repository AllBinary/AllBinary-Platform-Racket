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
;; package org.allbinary.logic.io

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/BufferedWriter.rkt"
  "../../../../java/io/FileWriter.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFileNativeUtil.rkt" (AbFileNativeUtil.jm_get_1)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define BufferedWriterUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.BufferedWriterUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonLabels JR.null])
    (field [f_REMOVING_OLD JR.null])
    (define/public (jm_overwrite_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)))
         ((lambda (_path _data)
    (let ([_abFile JR.null][_name JR.null][_abFileDirectory JR.null][_stringBuilder JR.null][_result JR.null])
      (let/ec jreturn
        (set! _abFile (AbFile.jm_createAbFile_1 _path))
        (if (JR.send _abFile jm_exists_0)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_REMOVING_OLD this) _path) this (JR.get-field f_CREATE (JR.get-field f_commonStrings this)))
            (JR.send _abFile jm_delete_0))
            (begin
            (set! _name (JR.send (AbPathData.jm_getInstance_0) jm_removeNameFromPath_1 _path))
            (set! _abFileDirectory (AbFile.jm_createAbFile_1 _name))
            (if (JR.send _abFileDirectory jm_exists_0)
                (begin
                (void))
                (begin
                (set! _stringBuilder (StringMaker.jnew_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_CREATE (JR.get-field f_commonStrings this))) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonLabels this))) jm_append_1 _name) jm_toString_0) this (JR.get-field f_CREATE (JR.get-field f_commonStrings this)))
                (set! _result (JR.send _abFileDirectory jm_mkdirs_0))
                (JR.send _stringBuilder jm_delete_2 0 (JR.valueCall _stringBuilder 'jm_length_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_RESULT_ (JR.get-field f_commonLabels this))) jm_appendboolean_1 _result) jm_toString_0) this (JR.get-field f_CREATE (JR.get-field f_commonStrings this)))))))
        (JR.send this jm_write_2 _abFile _data)))) jp1 jp2)]
        [else
         ((lambda (_abFile _data)
    (let ([_name JR.null][_abFileDirectory JR.null][_stringBuilder JR.null][_result JR.null])
      (let/ec jreturn
        (if (JR.send _abFile jm_exists_0)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_REMOVING_OLD this) (JR.send _abFile jm_getPath_0)) this (JR.get-field f_CREATE (JR.get-field f_commonStrings this)))
            (JR.send _abFile jm_delete_0))
            (begin
            (set! _name (JR.send (AbPathData.jm_getInstance_0) jm_removeNameFromPath_1 (JR.send _abFile jm_getAbsolutePath_0)))
            (set! _abFileDirectory (AbFile.jm_createAbFile_1 _name))
            (if (JR.send _abFileDirectory jm_exists_0)
                (begin
                (void))
                (begin
                (set! _stringBuilder (StringMaker.jnew_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_CREATE (JR.get-field f_commonStrings this))) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonLabels this))) jm_append_1 _name) jm_toString_0) this (JR.get-field f_CREATE (JR.get-field f_commonStrings this)))
                (set! _result (JR.send _abFileDirectory jm_mkdirs_0))
                (JR.send _stringBuilder jm_delete_2 0 (JR.valueCall _stringBuilder 'jm_length_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_RESULT_ (JR.get-field f_commonLabels this))) jm_appendboolean_1 _result) jm_toString_0) this (JR.get-field f_CREATE (JR.get-field f_commonStrings this)))))))
        (JR.send this jm_write_2 _abFile _data)))) jp1 jp2)]))
    (define/public (jm_write_2 _abFile _data)
    (let ([_fileOut JR.null])
      (let/ec jreturn
        (set! _fileOut (BufferedWriter.jnew_1 (FileWriter.jnew_1 (AbFileNativeUtil.jm_get_1 _abFile))))
        (JR.send _fileOut jm_write_3 _data 0 (string-length _data))
        (JR.send _fileOut jm_newLine_0)
        (JR.send _fileOut jm_flush_0))))))
(define (BufferedWriterUtil.jclassValue) BufferedWriterUtil%)
(JR.registerType "BufferedWriterUtil" BufferedWriterUtil%)

(define BufferedWriterUtil.jcell_instance 'jnone)
(define (BufferedWriterUtil.jstatic_instance)
  (when (eq? BufferedWriterUtil.jcell_instance 'jnone) (set! BufferedWriterUtil.jcell_instance (BufferedWriterUtil.jnew_0)))
  BufferedWriterUtil.jcell_instance)
(define (BufferedWriterUtil.jsetstatic_instance value) (set! BufferedWriterUtil.jcell_instance value))

(define (BufferedWriterUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonLabels this (CommonLabels.jm_getInstance_0))
    (set-field! f_REMOVING_OLD this "Remove old for overwriting: ")
  (void))
(define (BufferedWriterUtil.jnew_0)
  (define this (new BufferedWriterUtil% [jclass "BufferedWriterUtil"]))
  (BufferedWriterUtil.jinit_0 this)
  this)

(define (BufferedWriterUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BufferedWriterUtil.jstatic_instance)))))



