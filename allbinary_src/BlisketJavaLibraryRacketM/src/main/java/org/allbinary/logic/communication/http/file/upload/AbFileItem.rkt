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
;; package org.allbinary.logic.communication.http.file.upload

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/io/File.rkt"
  "../../../../../../../java/io/IOException.rkt"
  "../../../../../../../java/io/InputStream.rkt"
  "../../../../../../../java/io/OutputStream.rkt"
  "../../../../../../../java/io/UnsupportedEncodingException.rkt"
  "../../../../../../../org/apache/commons/fileupload/FileItem.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/apache/commons/fileupload/FileItemUtil.rkt" (FileItemUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/apache/commons/fileupload/FileItem.rkt"))

(define AbFileItem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.file.upload.AbFileItem")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_name JR.null])
    (field [f_fieldName JR.null])
    (field [f_byteArray JR.null])
    (define/public (jm_getInputStream_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "IOException" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_getContentType_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_isInMemory_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length (JR.get-field f_byteArray this))))))
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_byteArray this)))))
    (define/public (jm_getString_1 _encoding)
    (let ()
      (let/ec jreturn
        (jreturn (JR.fromChars (JR.get-field f_byteArray this) _encoding)))))
    (define/public (jm_getString_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getString" _e)))
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))])
            (jreturn (JR.send (FileItemUtil.jm_getInstance_0) jm_getString_1 (JR.get-field f_byteArray this)))))))
    (define/public (jm_write_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "File"))
         ((lambda (_file)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this))))))) jp1)]
        [else
         ((lambda (_file)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this))))))) jp1)]))
    (define/public (jm_delete_0)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)) "delete()"))))
    (define/public (jm_getFieldName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_fieldName this)))))
    (define/public (jm_setFieldName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fieldName this _name))))
    (define/public (jm_isFormField_0)
    (let ()
      (let/ec jreturn
        (if (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_fieldName this))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/public (jm_setFormField_1 _state)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getOutputStream_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "IOException" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_getHeaders_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_setHeaders_1 _fih)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))))
(define (AbFileItem.jclassValue) AbFileItem%)
(JR.registerType "AbFileItem" AbFileItem%)

(define (AbFileItem.jinit_3 this _name _fieldName _byteArray)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_fieldName this _fieldName)
        (JR.set-field! f_byteArray this _byteArray))))
(define (AbFileItem.jnew_3 _name _fieldName _byteArray)
  (define this (new AbFileItem% [jclass "AbFileItem"]))
  (AbFileItem.jinit_3 this _name _fieldName _byteArray)
  this)



