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
;; package org.allbinary.logic.communication.sql

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/sql/ResultSet.rkt"
  "../../../../../java/sql/ResultSetMetaData.rkt"
  "../../../../../java/util/Calendar.rkt"
  "../../../../../java/io/OutputStream.rkt"
  "../../../../../java/lang/Long.rkt"
  "../../../../../java/lang/StringBuilder.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbFileOutputStream.rkt" (AbFileOutputStream.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/BufferedLineReader.rkt" (BufferedLineReader.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1 AbFile.jm_createAbFile_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_create_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2 AbPath.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./SqlStrings.rkt" (SqlStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define AbSqlTableUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlTableUtil")
    (field [f_logUtil JR.null])
    (field [f_EXTENSION JR.null])
    (field [f_END JR.null])
    (field [f_SAVING_BACKUP_PATH JR.null])
    (field [f_FILE_LABEL JR.null])
    (field [f_METHOD_RESTORE_TABLE JR.null])
    (field [f_METHOD_BACKUP_TABLE JR.null])
    (field [f_METHOD_BACKUP_FILE JR.null])
    (field [f_METHOD_GET_OUTPUT_STREAM JR.null])
    (field [f_TABLE_CREATION_SUCCESS JR.null])
    (field [f_DROPPED_SUCCESS JR.null])
    (field [f_SAVING JR.null])
    (field [f_APPENDING JR.null])
    (field [f_TABLE_LABEL JR.null])
    (field [f_BACKUP_SUCCESS JR.null])
    (field [f_ERROR_CREATING JR.null])
    (field [f_TOTAL_LABEL JR.null])
    (field [f_SECTION_LABEL JR.null])
    (field [f_DASH JR.null])
    (field [f_PORTION_RESTORED JR.null])
    (field [f_specialCharArray JR.null])
    (field [f_NEW_LINE JR.null])
    (field [f_stringUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_sqlStrings JR.null])
    (define/public (jm_getOutputStream_2 _backupPath _tableName)
    (let ([_fileName JR.null][_backupFilePath JR.null][_backupFile JR.null][_outputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Create File" this (JR.get-field f_METHOD_GET_OUTPUT_STREAM this) _e)))
            (jreturn JR.null)))])
            (set! _fileName (JR.concat _tableName (JR.get-field f_EXTENSION this)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_SAVING this) _tableName) this (JR.get-field f_METHOD_GET_OUTPUT_STREAM this))))
            (set! _backupFilePath (AbPath.jnew_2 _backupPath _fileName))
            (set! _backupFile (AbFile.jm_createAbFile_1 _backupFilePath))
            (when (JR.send _backupFile jm_exists_0)
                (begin
                (JR.send this jm_backupFile_3 _backupFilePath _backupPath _tableName)
                (JR.send _backupFile jm_delete_0)))
            (JR.send _backupFile jm_createNewFile_0)
            (set! _outputStream (AbFileOutputStream.jnew_1 _backupFile))
            (jreturn _outputStream)))))
    (define/public (jm_backupFile_3 _path _backupPath _tableName)
    (let ([_calendar JR.null][_timeLong JR.null][_time JR.null][_stringBuffer JR.null][_fileName JR.null][_backupAbPath JR.null][_backupFileBak JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_BACKUP_FILE this) _e)))
            (jreturn #f)))])
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _timeLong (JR.send _calendar jm_getTimeInMillis_0))
            (set! _time (JR.str _timeLong))
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _fileName (JR.concat _tableName (JR.get-field f_EXTENSION this)))
            (JR.send _stringBuffer jm_append_1 _backupPath)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
            (JR.send _stringBuffer jm_append_1 _time)
            (set! _backupAbPath (AbPath.jnew_1 (JR.send _stringBuffer jm_toString_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SAVING_BACKUP_PATH this))
                (JR.send _stringBuffer jm_append_1 (JR.send _backupAbPath jm_toFileSystemString_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_FILE_LABEL this))
                (JR.send _stringBuffer jm_append_1 _fileName)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_BACKUP_FILE this))))
            (Directory.jm_create_1 _backupAbPath)
            (set! _backupFileBak (AbFile.jm_createAbFile_1 (JR.send _backupAbPath jm_toFileSystemString_0)))
            (JR.send _backupFileBak jm_createNewFile_0)
            (JR.send (FileUtil.jm_getInstance_0) jm_copy_2 _path _backupAbPath)
            (jreturn #t)))))
    (define/public (jm_convertNewLines_1 _value)
    (let ([_stringBuffer JR.null][_index JR.null][_lastIndex JR.null][_nextLine JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _index 0)
        (set! _lastIndex 0)
        (let/ec jbreak (let jloop () (when (< _index (string-length _value))
                (let/ec jcontinue
            (set! _index (JR.indexOf _value (vector-ref (JR.get-field f_specialCharArray this) 0) _lastIndex))
            (if (not (= _index (JR.i32 (- 1))))
                (begin
                (set! _nextLine (JR.substring _value _lastIndex (JR.i32 (- _index 1))))
                (JR.send _stringBuffer jm_append_1 _nextLine)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE this))
                (set! _lastIndex (JR.i32 (+ _index 1))))
                (begin
                (jbreak (void))))) (jloop))))
        (when (< _lastIndex (string-length _value))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.substring _value _lastIndex (string-length _value)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_backupTable_1 _abSqlTable)
    (let ([_tableName JR.null][_count JR.null][_sqlStatement JR.null][_path JR.null][_rset JR.null][_rsmd JR.null][_colNum JR.null][_QUERY_START JR.null][_stringBuffer JR.null][_outputStream JR.null][_value JR.null][_i JR.null][_sqlStatementLine JR.null])
      (let/ec jreturn
        (set! _tableName (JR.send _abSqlTable jm_getTableName_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Backup Table Failed\nSQL Statement" this (JR.get-field f_METHOD_BACKUP_TABLE this) _e)))
            (jreturn (JR.concat (JR.concat (JR.get-field f_TABLE_LABEL this) _tableName) " Backup Failed"))))])
            (set! _count 0)
            (set! _sqlStatement (JR.concat (JR.get-field f_SELECT_ALL_FROM (JR.get-field f_sqlStrings this)) _tableName))
            (set! _path (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_BACKUP_PATH (PATH_GLOBALS.jm_getInstance_0))))
            (when (not (Directory.jm_create_1 (AbPath.jnew_1 _path)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ERROR_CREATING this) _path) this (JR.get-field f_METHOD_BACKUP_TABLE this))))))
            (set! _rset (JR.send _abSqlTable jm_executeSQLStatement_1 _sqlStatement))
            (set! _rsmd (JR.send _rset jm_getMetaData_0))
            (set! _colNum (JR.send _rsmd jm_getColumnCount_0))
            (set! _QUERY_START (JR.toString (JR.send (JR.send (JR.send (StringBuilder.jnew_0) jm_append_1 (JR.get-field f_INSERT_INTO (JR.get-field f_sqlStrings this))) jm_append_1 _tableName) jm_append_1 (JR.get-field f_VALUES (JR.get-field f_sqlStrings this)))))
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _outputStream (JR.send this jm_getOutputStream_2 _path _tableName))
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 _QUERY_START)
                (begin
                    (set! _i 1)
                    (let/ec jbreak (let jloop () (when (< _i _colNum)
                        (let/ec jcontinue
                    (set! _value (JR.send _rset jm_getString_1 _i))
                    (JR.send _stringBuffer jm_append_1 (JR.send this jm_convertNewLines_1 _value))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_SINGLE_QUOTE_COMMA_SEP (JR.get-field f_sqlStrings this))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (JR.send _stringBuffer jm_append_1 (JR.send _rset jm_getString_1 _colNum))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_END this))
                (set! _sqlStatementLine (JR.send _stringBuffer jm_toString_0))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_APPENDING this) _sqlStatementLine) this (JR.get-field f_METHOD_BACKUP_TABLE this))))
                (JR.send _outputStream jm_write_1 (JR.getBytes _sqlStatementLine))) (jloop))))
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _outputStream)
            (jreturn (JR.concat (JR.concat (JR.get-field f_TABLE_LABEL this) _tableName) (JR.get-field f_BACKUP_SUCCESS this)))))))
    (define/public (jm_restoreTable_2 _abSqlTable _portion)
    (let ([_tableName JR.null][_path JR.null][_current JR.null][_backupFile JR.null][_bufferedLineReader JR.null][_size JR.null][_section JR.null][_start JR.null][_end JR.null][_stringBuffer JR.null][_line JR.null])
      (let/ec jreturn
        (set! _tableName (JR.send _abSqlTable jm_getTableName_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Restore Table Failed\nSQL Statement" this (JR.get-field f_METHOD_RESTORE_TABLE this) _e)))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_TABLE_LABEL this))
            (JR.send _stringBuffer jm_append_1 _tableName)
            (JR.send _stringBuffer jm_append_1 " Restoration Failed")
            (jreturn (JR.send _stringBuffer jm_toString_0))))])
            (set! _path (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_BACKUP_PATH (PATH_GLOBALS.jm_getInstance_0))))
            (set! _current (JR.valueCall (JR.send _portion jm_getCurrent_0) 'jm_intValue_0))
            (when (= _current 0)
                (begin
                (when (Directory.jm_create_1 (AbPath.jnew_1 _path))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ERROR_CREATING this) _path) this (JR.get-field f_METHOD_RESTORE_TABLE this))))))))
            (set! _backupFile (AbFile.jm_createAbFile_2 _path (JR.concat _tableName (JR.get-field f_EXTENSION this))))
            (set! _bufferedLineReader (BufferedLineReader.jnew_1 _backupFile))
            (set! _size (JR.send _bufferedLineReader jm_getSize_0))
            (set! _section (JR.i32 (+ (JR.ldiv _size (JR.valueCall (JR.send _portion jm_getTotal_0) 'jm_intValue_0)) 1)))
            (set! _start (JR.i64 (* _section _current)))
            (set! _end (JR.i64 (+ _start _section)))
            (when (> _end _size)
                (begin
                (set! _end _size)))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_TOTAL_LABEL this))
            (JR.send _stringBuffer jm_append_1 _size)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SECTION_LABEL this))
            (JR.send _stringBuffer jm_append_1 _start)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_DASH this))
            (JR.send _stringBuffer jm_append_1 _end)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_RESTORE_TABLE this))))
            (JR.send _bufferedLineReader jm_readUpToLines_1 _start)
            (set! _line (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
            (let/ec jbreak (let jloop () (when (and (< (JR.send _bufferedLineReader jm_getCurrent_0) _end) (JR.send _bufferedLineReader jm_ready_0))
                    (let/ec jcontinue
                (set! _line (JR.send _bufferedLineReader jm_readLine_0))
                (when (> (string-length _line) 1)
                    (begin
                    (JR.send _abSqlTable jm_executeSQLStatement_1 _line)))) (jloop))))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_TABLE_LABEL this))
            (JR.send _stringBuffer jm_append_1 _tableName)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_PORTION_RESTORED this))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))))
(define (AbSqlTableUtil.jclassValue) AbSqlTableUtil%)
(JR.registerType "AbSqlTableUtil" AbSqlTableUtil%)

(define AbSqlTableUtil.jcell_instance 'jnone)
(define (AbSqlTableUtil.jstatic_instance)
  (when (eq? AbSqlTableUtil.jcell_instance 'jnone) (set! AbSqlTableUtil.jcell_instance (AbSqlTableUtil.jnew_0)))
  AbSqlTableUtil.jcell_instance)
(define (AbSqlTableUtil.jsetstatic_instance value) (set! AbSqlTableUtil.jcell_instance value))

(define (AbSqlTableUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_EXTENSION this ".adb")
    (set-field! f_END this "')\n")
    (set-field! f_SAVING_BACKUP_PATH this "Saving Backup: Path: ")
    (set-field! f_FILE_LABEL this " File: ")
    (set-field! f_METHOD_RESTORE_TABLE this "restoreTable()")
    (set-field! f_METHOD_BACKUP_TABLE this "backupTable()")
    (set-field! f_METHOD_BACKUP_FILE this "backupFile()")
    (set-field! f_METHOD_GET_OUTPUT_STREAM this "getOutputStream()")
    (set-field! f_TABLE_CREATION_SUCCESS this "Table Creation Successful: ")
    (set-field! f_DROPPED_SUCCESS this " Dropped Successfully")
    (set-field! f_SAVING this "Saving: ")
    (set-field! f_APPENDING this "Appending: ")
    (set-field! f_TABLE_LABEL this "Table: ")
    (set-field! f_BACKUP_SUCCESS this " Backup Success")
    (set-field! f_ERROR_CREATING this "Error Creating: ")
    (set-field! f_TOTAL_LABEL this " Total: ")
    (set-field! f_SECTION_LABEL this " Section: ")
    (set-field! f_DASH this " - ")
    (set-field! f_PORTION_RESTORED this " Portion Restored")
    (set-field! f_specialCharArray this (JR.typedArray #\C (vector 10 12 13)))
    (set-field! f_NEW_LINE this "\\n")
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_sqlStrings this (SqlStrings.jm_getInstance_0))
  (void))
(define (AbSqlTableUtil.jnew_0)
  (define this (new AbSqlTableUtil% [jclass "AbSqlTableUtil"]))
  (AbSqlTableUtil.jinit_0 this)
  this)

(define (AbSqlTableUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbSqlTableUtil.jstatic_instance)))))



