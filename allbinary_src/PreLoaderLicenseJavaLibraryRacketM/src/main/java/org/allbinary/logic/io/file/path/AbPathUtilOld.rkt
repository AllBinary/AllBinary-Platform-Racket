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
;; package org.allbinary.logic.io.file.path

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FilePathData.rkt" (FilePathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2 AbPath.jm_createAbPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

;Used to correct user input for paths
(define AbPathUtilOld%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.path.AbPathUtilOld")
    (field [f_logUtil JR.null])
    (field [f_abPathData JR.null])
    (field [f_filePathData JR.null])
    (define/public (jm_getExtension_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_filePath)
    (let ([_beginIndex JR.null][_extension JR.null])
      (let/ec jreturn
        (when (< (string-length _filePath) (AbPathUtilOld.jstatic_MIN))
            (begin
            (raise (JR.newException "Exception" "Could not be a file path since its less that 4 characters"))))
        (set! _beginIndex (JR.i32 (- (string-length _filePath) (AbPathUtilOld.jstatic_MIN))))
        (set! _extension (JR.substring _filePath (JR.i32 (+ _beginIndex 1))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "FileExtension: " _extension) this "getExtension()")))
        (jreturn _extension)))) jp1)]
        [(and (JR.namedInstance? jp1 "AbFilePath"))
         ((lambda (_abFilePath)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getExtension_1 (JR.send _abFilePath jm_toString_0)))))) jp1)]
        [else
         ((lambda (_abPath)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getExtension_1 (JR.send _abPath jm_toString_0)))))) jp1)]))
    (define/public (jm_getWithoutExtension_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_filePath)
    (let ([_endIndex JR.null][_pathWithoutExtension JR.null])
      (let/ec jreturn
        (when (< (string-length _filePath) (AbPathUtilOld.jstatic_MIN))
            (begin
            (raise (JR.newException "Exception" "Could not be a file path since its less that 4 characters"))))
        (set! _endIndex (JR.i32 (- (string-length _filePath) (AbPathUtilOld.jstatic_MIN))))
        (set! _pathWithoutExtension (JR.substring _filePath 0 _endIndex))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "FileWithoutExtension: " _pathWithoutExtension) this "getWithoutExtension()")))
        (jreturn _pathWithoutExtension)))) jp1)]
        [(and (JR.namedInstance? jp1 "AbFilePath"))
         ((lambda (_abFilePath)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getWithoutExtension_1 (JR.send _abFilePath jm_toString_0)))))) jp1)]
        [else
         ((lambda (_abPath)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getWithoutExtension_1 (JR.send _abPath jm_toString_0)))))) jp1)]))
    (define/public (jm_isValid_1 _path)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_isValidStart_1 _path)
            (begin
            (when (JR.send this jm_isValidEnd_1 _path)
                (begin
                (jreturn #t)))))
        (jreturn #f))))
    (define/public (jm_isValidStart_1 _path)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.charAt _path 0) (JR.get-field f_SEPARATORCHAR (JR.get-field f_abPathData this)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isValidEnd_1 _path)
    (let ()
      (let/ec jreturn
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _path)
            (begin
            (jreturn #f)))
        (if (eq? (JR.charAt _path (JR.i32 (- (string-length _path) 1))) (JR.get-field f_SEPARATORCHAR (JR.get-field f_abPathData this)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_adjustStart_1 _path)
    (let ()
      (let/ec jreturn
        (when (not (JR.send this jm_isValidStart_1 _path))
            (begin
            (set! _path (JR.concat (JR.get-field f_SEPARATOR (JR.get-field f_abPathData this)) _path))))
        (jreturn _path))))
    (define/public (jm_adjustEnd_1 _path)
    (let ()
      (let/ec jreturn
        (when (not (JR.send this jm_isValidEnd_1 _path))
            (begin
            (set! _path (JR.concat _path (JR.get-field f_SEPARATOR (JR.get-field f_abPathData this))))))
        (jreturn _path))))
    (define/public (jm_adjust_1 _path)
    (let ()
      (let/ec jreturn
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _path)
            (begin
            (jreturn (JR.get-field f_SEPARATOR (JR.get-field f_abPathData this)))))
        (when (>= (JR.indexOf _path "\\") 0)
            (begin
            (set! _path (JR.replace _path 92 (JR.get-field f_SEPARATORCHAR (JR.get-field f_abPathData this))))))
        (jreturn _path))))
    (define/public (jm_getNameFromPath_1 _categoryPath)
    (let ([_endIndex JR.null][_categoryName JR.null])
      (let/ec jreturn
        (set! _endIndex (JR.lastIndexOf _categoryPath (JR.get-field f_SEPARATOR (JR.get-field f_abPathData this))))
        (when (< _endIndex 0)
            (begin
            (set! _endIndex (JR.lastIndexOf _categoryPath (JR.get-field f_SEPARATORCHAR (JR.get-field f_filePathData this))))))
        (when (< _endIndex 0)
            (begin
            (jreturn _categoryPath)))
        (if (= (string-length _categoryPath) (JR.i32 (+ _endIndex 1)))
            (begin
            (set! _categoryName (JR.substring _categoryPath 0 _endIndex))
            (jreturn (JR.send this jm_getNameFromPath_1 _categoryName)))
            (begin
            (set! _categoryName (JR.substring _categoryPath (JR.i32 (+ _endIndex 1))))
            (jreturn _categoryName))))))
    (define/public (jm_removeNameFromPath_1 _categoryPath)
    (let ([_endIndex JR.null][_categoryName JR.null])
      (let/ec jreturn
        (set! _endIndex (JR.lastIndexOf _categoryPath (JR.get-field f_SEPARATOR (JR.get-field f_abPathData this))))
        (when (< _endIndex 0)
            (begin
            (set! _endIndex (JR.lastIndexOf _categoryPath (JR.get-field f_SEPARATORCHAR (JR.get-field f_filePathData this))))))
        (when (< _endIndex 0)
            (begin
            (jreturn (AbPath.jm_createAbPath_0))))
        (if (= (string-length _categoryPath) (JR.i32 (+ _endIndex 1)))
            (begin
            (jreturn (JR.send this jm_removeNameFromPath_1 (JR.substring _categoryPath 0 (JR.i32 (- _endIndex 1))))))
            (begin
            (set! _categoryName (JR.substring _categoryPath 0 _endIndex))
            (jreturn (AbPath.jnew_2 _categoryName (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))))))
(define (AbPathUtilOld.jclassValue) AbPathUtilOld%)
(JR.registerType "AbPathUtilOld" AbPathUtilOld%)

(define AbPathUtilOld.jcell_instance 'jnone)
(define (AbPathUtilOld.jstatic_instance)
  (when (eq? AbPathUtilOld.jcell_instance 'jnone) (set! AbPathUtilOld.jcell_instance (AbPathUtilOld.jnew_0)))
  AbPathUtilOld.jcell_instance)
(define (AbPathUtilOld.jsetstatic_instance value) (set! AbPathUtilOld.jcell_instance value))

(define AbPathUtilOld.jcell_MIN 'jnone)
(define (AbPathUtilOld.jstatic_MIN)
  (when (eq? AbPathUtilOld.jcell_MIN 'jnone) (set! AbPathUtilOld.jcell_MIN 4))
  AbPathUtilOld.jcell_MIN)
(define (AbPathUtilOld.jsetstatic_MIN value) (set! AbPathUtilOld.jcell_MIN value))

(define (AbPathUtilOld.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abPathData this (AbPathData.jm_getInstance_0))
    (set-field! f_filePathData this (FilePathData.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AbPathUtilOld.jnew_0)
  (define this (new AbPathUtilOld% [jclass "AbPathUtilOld"]))
  (AbPathUtilOld.jinit_0 this)
  this)

(define (AbPathUtilOld.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbPathUtilOld.jstatic_instance)))))



