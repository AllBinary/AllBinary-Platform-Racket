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
;; package org.allbinary.business.user.commerce.inventory.item.download

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/sql/AbSqlData.rkt" (AbSqlData.jstatic_MAXSTRING AbSqlData.jstatic_MAXBLOB AbSqlData.jstatic_MAXNUM)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))

(define DownloadableItemValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation")
    (field [f_logUtil JR.null])
    (field [f_downloadableItem JR.null])
    (define/override (jm_isValid_0)
    (let ([_size JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getId_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getId_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getId_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (when (and (not (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getId_0))) (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 (JR.send (JR.get-field f_downloadableItem this) jm_getId_0))))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getSystem_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getSystem_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getSystem_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getPlatform_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getPlatform_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getPlatform_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getSpecialName_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getSpecialName_0) 'jm_length_0) 0)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getSpecialName_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getVersion_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getVersion_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getVersion_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getChanges_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getChanges_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getChanges_0) 'jm_length_0) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (jreturn #f)))
            (if (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getSize_0))
                (begin
                (jreturn #f))
                (begin
                (set! _size (JR.toString (JR.send (JR.get-field f_downloadableItem this) jm_getSize_0)))
                (when (or (< (string-length _size) 1) (> (string-length _size) (AbSqlData.jstatic_MAXNUM)))
                    (begin
                    (jreturn #f)))))
            (if (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getValidTime_0))
                (begin
                (jreturn #f))
                (begin
                (set! _size (JR.toString (JR.send (JR.get-field f_downloadableItem this) jm_getValidTime_0)))
                (when (or (< (string-length _size) 1) (> (string-length _size) (AbSqlData.jstatic_MAXNUM)))
                    (begin
                    (jreturn #f)))))
            (if (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getRetries_0))
                (begin
                (jreturn #f))
                (begin
                (set! _size (JR.toString (JR.send (JR.get-field f_downloadableItem this) jm_getRetries_0)))
                (when (or (< (string-length _size) 1) (> (string-length _size) (AbSqlData.jstatic_MAXNUM)))
                    (begin
                    (jreturn #f)))))
            (jreturn #t)))))
    (define/override (jm_validationInfo_0)
    (let ([_stringBuffer JR.null][_size JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getId_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getId_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getId_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Id is invalid. Must be number < ")
                (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXNUM))
                (JR.send _stringBuffer jm_append_1 " and > 0 digits.<br/>")))
            (when (and (not (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getId_0))) (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 (JR.send (JR.get-field f_downloadableItem this) jm_getId_0))))
                (begin
                (JR.send _stringBuffer jm_append_1 "Id is invalid. Must be > 0.<br/>")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getSystem_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getSystem_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getSystem_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 "System value is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXSTRING))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters long.<br/>")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getPlatform_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getPlatform_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getPlatform_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Platform value is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXSTRING))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters long.<br/>")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getSpecialName_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getSpecialName_0) 'jm_length_0) 0)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getSpecialName_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Special Name value is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXSTRING))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters long.<br/>")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getVersion_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getVersion_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getVersion_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Version value is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXSTRING))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters long.<br/>")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getChanges_0)) (< (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getChanges_0) 'jm_length_0) 0)) (> (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getChanges_0) 'jm_length_0) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Changes value is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXBLOB))
                (JR.send _stringBuffer jm_append_1 " and >= 0 characters long.<br/>")))
            (if (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getSize_0))
                (begin
                (JR.send _stringBuffer jm_append_1 "File Size is null"))
                (begin
                (set! _size (JR.toString (JR.send (JR.get-field f_downloadableItem this) jm_getSize_0)))
                (when (or (< (string-length _size) 1) (> (string-length _size) (AbSqlData.jstatic_MAXNUM)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "File Size is invalid. Must be number < ")
                    (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXNUM))
                    (JR.send _stringBuffer jm_append_1 " and > 0 digits.<br/>")))))
            (if (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getValidTime_0))
                (begin
                (JR.send _stringBuffer jm_append_1 "Valid Time is null"))
                (begin
                (set! _size (JR.toString (JR.send (JR.get-field f_downloadableItem this) jm_getValidTime_0)))
                (when (or (< (string-length _size) 1) (> (string-length _size) (AbSqlData.jstatic_MAXNUM)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "Valid Time is invalid. Must be number < ")
                    (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXNUM))
                    (JR.send _stringBuffer jm_append_1 " and > 0 digits.<br/>")))))
            (if (JR.null? (JR.send (JR.get-field f_downloadableItem this) jm_getRetries_0))
                (begin
                (JR.send _stringBuffer jm_append_1 "Retries is null"))
                (begin
                (set! _size (JR.toString (JR.send (JR.get-field f_downloadableItem this) jm_getRetries_0)))
                (when (or (< (string-length _size) 1) (> (string-length _size) (AbSqlData.jstatic_MAXNUM)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "Retries is invalid. Must be number < ")
                    (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXNUM))
                    (JR.send _stringBuffer jm_append_1 " and > 0 digits.<br/>")))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/override (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (DownloadableItemValidation.jclassValue) DownloadableItemValidation%)
(JR.registerType "DownloadableItemValidation" DownloadableItemValidation%)

(JR.registerClass! DownloadableItemValidation% Validation% #f)

(define (DownloadableItemValidation.jinit_1 this _downloadableItem)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_downloadableItem this _downloadableItem))))
(define (DownloadableItemValidation.jnew_1 _downloadableItem)
  (JR.clinitChain Validation%)
  (define this (new DownloadableItemValidation% [jclass "DownloadableItemValidation"]))
  (DownloadableItemValidation.jinit_1 this _downloadableItem)
  this)



