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
;; package org.allbinary.log

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/io/BufferedReader.rkt"
  "../../../java/io/BufferedWriter.rkt"
  "../../../java/io/File.rkt"
  "../../../java/io/FileReader.rkt"
  "../../../java/io/FileWriter.rkt"
  "../../../java/io/RandomAccessFile.rkt"
  "../../../java/lang/System.rkt")
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogFormatUtil.rkt" (LogFormatUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define FileLog%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.log.FileLog")))
(define (FileLog.jclassValue) FileLog%)
(JR.registerType "FileLog" FileLog%)

(define FileLog.jcell_stringUtil 'jnone)
(define (FileLog.jstatic_stringUtil)
  (when (eq? FileLog.jcell_stringUtil 'jnone) (set! FileLog.jcell_stringUtil (StringUtil.jm_getInstance_0)))
  FileLog.jcell_stringUtil)
(define (FileLog.jsetstatic_stringUtil value) (set! FileLog.jcell_stringUtil value))

(define FileLog.jcell_logLength 'jnone)
(define (FileLog.jstatic_logLength)
  (when (eq? FileLog.jcell_logLength 'jnone) (set! FileLog.jcell_logLength 33000000))
  FileLog.jcell_logLength)
(define (FileLog.jsetstatic_logLength value) (set! FileLog.jcell_logLength value))

(define FileLog.jcell_logPath 'jnone)
(define (FileLog.jstatic_logPath)
  (when (eq? FileLog.jcell_logPath 'jnone) (set! FileLog.jcell_logPath "g:\\log\\"))
  FileLog.jcell_logPath)
(define (FileLog.jsetstatic_logPath value) (set! FileLog.jcell_logPath value))

(define FileLog.jcell_extension 'jnone)
(define (FileLog.jstatic_extension)
  (when (eq? FileLog.jcell_extension 'jnone) (set! FileLog.jcell_extension (JR.copyString "dat")))
  FileLog.jcell_extension)
(define (FileLog.jsetstatic_extension value) (set! FileLog.jcell_extension value))

(define FileLog.jcell_fileName 'jnone)
(define (FileLog.jstatic_fileName)
  (when (eq? FileLog.jcell_fileName 'jnone) (set! FileLog.jcell_fileName (JR.copyString (JR.concat "log." (FileLog.jstatic_extension)))))
  FileLog.jcell_fileName)
(define (FileLog.jsetstatic_fileName value) (set! FileLog.jcell_fileName value))

(define FileLog.jcell_backupFileName 'jnone)
(define (FileLog.jstatic_backupFileName)
  (when (eq? FileLog.jcell_backupFileName 'jnone) (set! FileLog.jcell_backupFileName (JR.send (FileLog.jstatic_fileName) jm_concat_1 ".bak")))
  FileLog.jcell_backupFileName)
(define (FileLog.jsetstatic_backupFileName value) (set! FileLog.jcell_backupFileName value))

(define FileLog.jcell_ORG_ALLBINARY 'jnone)
(define (FileLog.jstatic_ORG_ALLBINARY)
  (when (eq? FileLog.jcell_ORG_ALLBINARY 'jnone) (set! FileLog.jcell_ORG_ALLBINARY "org.allbinary: "))
  FileLog.jcell_ORG_ALLBINARY)
(define (FileLog.jsetstatic_ORG_ALLBINARY value) (set! FileLog.jcell_ORG_ALLBINARY value))

(define FileLog.jcell_firstTime 'jnone)
(define (FileLog.jstatic_firstTime)
  (when (eq? FileLog.jcell_firstTime 'jnone) (set! FileLog.jcell_firstTime #t))
  FileLog.jcell_firstTime)
(define (FileLog.jsetstatic_firstTime value) (set! FileLog.jcell_firstTime value))

(define FileLog.jcell_logFile 'jnone)
(define (FileLog.jstatic_logFile)
  (when (eq? FileLog.jcell_logFile 'jnone) (set! FileLog.jcell_logFile (File.jnew_2 (FileLog.jstatic_logPath) (FileLog.jstatic_fileName))))
  FileLog.jcell_logFile)
(define (FileLog.jsetstatic_logFile value) (set! FileLog.jcell_logFile value))

(define FileLog.jcell_logFileBak 'jnone)
(define (FileLog.jstatic_logFileBak)
  (when (eq? FileLog.jcell_logFileBak 'jnone) (set! FileLog.jcell_logFileBak JR.null))
  FileLog.jcell_logFileBak)
(define (FileLog.jsetstatic_logFileBak value) (set! FileLog.jcell_logFileBak value))

(define FileLog.jcell_fileOut 'jnone)
(define (FileLog.jstatic_fileOut)
  (when (eq? FileLog.jcell_fileOut 'jnone) (set! FileLog.jcell_fileOut JR.null))
  FileLog.jcell_fileOut)
(define (FileLog.jsetstatic_fileOut value) (set! FileLog.jcell_fileOut value))

(define FileLog.jcell_backupIndex 'jnone)
(define (FileLog.jstatic_backupIndex)
  (when (eq? FileLog.jcell_backupIndex 'jnone) (set! FileLog.jcell_backupIndex 0))
  FileLog.jcell_backupIndex)
(define (FileLog.jsetstatic_backupIndex value) (set! FileLog.jcell_backupIndex value))

(define (FileLog.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (FileLog.jnew_0)
  (define this (new FileLog% [jclass "FileLog"]))
  (FileLog.jinit_0 this)
  this)

(define (FileLog.jm_createLogFile_0)
    (let ([_raFile JR.null][_canWrite JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.println (JR.concat "Error Creating Log: " (JR.str _e)))
            (jreturn #f)))])
            (set! FileLog.jcell_logFile (File.jnew_2 (FileLog.jstatic_logPath) (FileLog.jstatic_fileName)))
            (if (not (FileLog.jstatic_firstTime))
                (begin
                (set! FileLog.jcell_fileOut (BufferedWriter.jnew_1 (FileWriter.jnew_1 (FileLog.jstatic_logFile)))))
                (begin
                (set! FileLog.jcell_firstTime #f)
                (set! _raFile (RandomAccessFile.jnew_2 (FileLog.jstatic_logFile) "rw"))
                (JR.send _raFile jm_seek_1 (JR.valueCall _raFile 'jm_length_0))
                (set! FileLog.jcell_fileOut (BufferedWriter.jnew_1 (FileWriter.jnew_1 (JR.send _raFile jm_getFD_0))))))
            (set! _canWrite (JR.send (FileLog.jstatic_logFile) jm_canWrite_0))
            (jreturn _canWrite)))))

(define (FileLog.jm_createLogFileBackup_0)
    (let ([_stringMaker JR.null][_line JR.null][_tmpOut JR.null][_tmpIn JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.println (JR.concat "Error Creating Backup: " (JR.str _e)))
            (jreturn #f)))])
            (set! _stringMaker (StringMaker.jnew_0))
            (set! FileLog.jcell_logFileBak (File.jnew_2 (FileLog.jstatic_logPath) (JR.send (JR.send (JR.send (JR.send _stringMaker jm_append_1 (FileLog.jstatic_backupFileName)) jm_append_1 (JR.get-field f_PERIOD (CommonSeps.jm_getInstance_0))) jm_appendint_1 (FileLog.jstatic_backupIndex)) jm_toString_0)))
            (let/ec jbreak (let jloop () (when (JR.send (FileLog.jstatic_logFileBak) jm_isFile_0)
                    (let/ec jcontinue
                (set! FileLog.jcell_backupIndex (JR.i32 (+ (FileLog.jstatic_backupIndex) 1)))
                (JR.send _stringMaker jm_delete_2 0 (JR.valueCall _stringMaker 'jm_length_0))
                (set! FileLog.jcell_logFileBak (File.jnew_2 (FileLog.jstatic_logPath) (JR.send (JR.send (JR.send (JR.send _stringMaker jm_append_1 (FileLog.jstatic_backupFileName)) jm_append_1 (JR.get-field f_PERIOD (CommonSeps.jm_getInstance_0))) jm_appendint_1 (FileLog.jstatic_backupIndex)) jm_toString_0)))) (jloop))))
            (set! _line "")
            (set! _tmpOut (BufferedWriter.jnew_1 (FileWriter.jnew_1 (FileLog.jstatic_logFileBak))))
            (set! _tmpIn (BufferedReader.jnew_1 (FileReader.jnew_1 (FileLog.jstatic_logFile))))
            (let/ec jbreak (let jloop () (when (JR.send _tmpIn jm_ready_0)
                    (let/ec jcontinue
                (set! _line (JR.send _tmpIn jm_readLine_0))
                (JR.send _tmpOut jm_write_3 _line 0 (string-length _line))
                (JR.send _tmpOut jm_newLine_0)) (jloop))))
            (JR.send _tmpOut jm_flush_0)
            (JR.send _tmpOut jm_close_0)
            (JR.send _tmpIn jm_close_0)
            (JR.send (FileLog.jstatic_logFile) jm_delete_0)
            (jreturn #t)))))

(define (FileLog.jm_put_3 jp1 jp2 jp3)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)) (or (JR.null? jp3) (string? jp3)))
         ((lambda (_specialMessage _className _functionName)
    (let ()
      (let/ec jreturn
        (jreturn (FileLog.jm_put_4 _specialMessage _className _functionName JR.null))))) jp1 jp2 jp3)]
        [else
         ((lambda (_specialMessage _anyType _functionName)
    (let ()
      (let/ec jreturn
        (jreturn (FileLog.jm_put_4 _specialMessage _anyType _functionName JR.null))))) jp1 jp2 jp3)]))

(define (FileLog.jm_put_4 jp1 jp2 jp3 jp4)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)) (or (JR.null? jp3) (string? jp3)) (JR.namedInstance? jp4 "Exception"))
         ((lambda (_specialMessage _className _functionName _exception)
    (let ([_length JR.null][_message JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn (JR.copyString (JR.concat "Error: " (JR.str _e))))))])
            (when (eq? (FileLog.jstatic_firstTime) #t)
                (begin
                (FileLog.jm_createLogFileBackup_0)
                (when (eq? (FileLog.jm_createLogFile_0) #f)
                    (begin
                    (jreturn (JR.copyString "Log File Creation Error"))))))
            (set! _length (JR.valueCall (FileLog.jstatic_logFile) 'jm_length_0))
            (when (> _length (FileLog.jstatic_logLength))
                (begin
                (when (or (not (FileLog.jm_createLogFileBackup_0)) (eq? (FileLog.jm_createLogFile_0) #f))
                    (begin
                    (jreturn (JR.copyString "Couldn't Create a Backup file"))))))
            (when (JR.null? _functionName)
                (begin
                (set! _functionName (JR.copyString (JR.get-field f_NULL_STRING (FileLog.jstatic_stringUtil))))))
            (when (JR.null? _specialMessage)
                (begin
                (set! _specialMessage (JR.copyString (JR.get-field f_NULL_STRING (FileLog.jstatic_stringUtil))))))
            (set! _message (JR.send (LogFormatUtil.jm_getInstance_0) jm_get_4 _className _functionName _specialMessage _exception))
            (JR.send (FileLog.jstatic_fileOut) jm_write_3 _message 0 (string-length _message))
            (JR.send (FileLog.jstatic_fileOut) jm_newLine_0)
            (JR.send (FileLog.jstatic_fileOut) jm_flush_0)
            (jreturn (JR.copyString (JR.concat (FileLog.jstatic_ORG_ALLBINARY) _message))))))) jp1 jp2 jp3 jp4)]
        [else
         ((lambda (_specialMessage _anyType _functionName _exception)
    (let ([_length JR.null][_className JR.null][_message JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn (JR.copyString (JR.concat "Error: " (JR.str _e))))))])
            (when (eq? (FileLog.jstatic_firstTime) #t)
                (begin
                (FileLog.jm_createLogFileBackup_0)
                (when (eq? (FileLog.jm_createLogFile_0) #f)
                    (begin
                    (jreturn (JR.copyString "Log File Creation Error"))))))
            (set! _length (JR.valueCall (FileLog.jstatic_logFile) 'jm_length_0))
            (when (> _length (FileLog.jstatic_logLength))
                (begin
                (when (or (not (FileLog.jm_createLogFileBackup_0)) (eq? (FileLog.jm_createLogFile_0) #f))
                    (begin
                    (jreturn (JR.copyString "Couldn't Create a Backup file"))))))
            (set! _className (JR.copyString (JR.get-field f_NULL_STRING (FileLog.jstatic_stringUtil))))
            (when (JR.null? _functionName)
                (begin
                (set! _functionName (JR.copyString (JR.get-field f_NULL_STRING (FileLog.jstatic_stringUtil))))))
            (when (JR.null? _specialMessage)
                (begin
                (set! _specialMessage (JR.copyString (JR.get-field f_NULL_STRING (FileLog.jstatic_stringUtil))))))
            (when (not (JR.null? (JR.javaClass _anyType)))
                (begin
                (set! _className (JR.copyString (JR.javaClass _anyType)))))
            (set! _message (JR.send (LogFormatUtil.jm_getInstance_0) jm_get_4 _className _functionName _specialMessage _exception))
            (JR.send (FileLog.jstatic_fileOut) jm_write_3 _message 0 (string-length _message))
            (JR.send (FileLog.jstatic_fileOut) jm_newLine_0)
            (JR.send (FileLog.jstatic_fileOut) jm_flush_0)
            (jreturn (JR.copyString (JR.concat (FileLog.jstatic_ORG_ALLBINARY) _message))))))) jp1 jp2 jp3 jp4)]))

(define (FileLog.jm_getFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (FileLog.jstatic_logPath) (FileLog.jstatic_fileName))))))



