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
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/java/anyType/clazz/ClassUtil.rkt" (ClassUtil.jm_viewAll_2)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/apache/commons/fileupload/FileItem.rkt" (FileItem.jclassValue)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define HttpFileUploadUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_isValid_1 _anyType)
    (let ()
      (let/ec jreturn
        (when (and (not (JR.null? _anyType)) (not (string? _anyType)))
            (begin
            (if (is-a? _anyType (FileItem.jclassValue))
                (begin
                (jreturn #t))
                (begin
                (raise (JR.newException "Exception" (JR.concat "Object Not Instance Of FileItem but is: " (ClassUtil.jm_viewAll_2 _anyType (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))))))))
        (jreturn #f))))))
(define (HttpFileUploadUtil.jclassValue) HttpFileUploadUtil%)
(JR.registerType "HttpFileUploadUtil" HttpFileUploadUtil%)

(define HttpFileUploadUtil.jcell_instance 'jnone)
(define (HttpFileUploadUtil.jstatic_instance)
  (when (eq? HttpFileUploadUtil.jcell_instance 'jnone) (set! HttpFileUploadUtil.jcell_instance (HttpFileUploadUtil.jnew_0)))
  HttpFileUploadUtil.jcell_instance)
(define (HttpFileUploadUtil.jsetstatic_instance value) (set! HttpFileUploadUtil.jcell_instance value))

(define (HttpFileUploadUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (HttpFileUploadUtil.jnew_0)
  (define this (new HttpFileUploadUtil% [jclass "HttpFileUploadUtil"]))
  (HttpFileUploadUtil.jinit_0 this)
  this)

(define (HttpFileUploadUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HttpFileUploadUtil.jstatic_instance)))))

(define (HttpFileUploadUtil.jm_log_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "FileItemStream"))
         ((lambda (_fileItem)
    (let ([_logUtil JR.null][_stringBuffer JR.null][_commonSeps JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (JR.send _stringBuffer jm_append_1 "FileItem Log:")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 "Content Type:")
        (JR.send _stringBuffer jm_append_1 (JR.send _fileItem jm_getContentType_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 "Field Name:")
        (JR.send _stringBuffer jm_append_1 (JR.send _fileItem jm_getFieldName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 "Name:")
        (JR.send _stringBuffer jm_append_1 (JR.send _fileItem jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 "Size:")
        (JR.send _stringBuffer jm_append_1 " Not Calculated Yet")
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTP (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send _logUtil jm_putF_3 (JR.send _stringBuffer jm_toString_0) (HttpFileUploadUtil.jm_getInstance_0) "log()")))))) jp1)]
        [else
         ((lambda (_fileItem)
    (let ([_logUtil JR.null][_stringBuffer JR.null][_commonSeps JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (JR.send _stringBuffer jm_append_1 "FileItem Log:")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 "Content Type:")
        (JR.send _stringBuffer jm_append_1 (JR.send _fileItem jm_getContentType_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 "Field Name:")
        (JR.send _stringBuffer jm_append_1 (JR.send _fileItem jm_getFieldName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 "Name:")
        (JR.send _stringBuffer jm_append_1 (JR.send _fileItem jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 "Size:")
        (JR.send _stringBuffer jm_appendlong_1 (JR.send _fileItem jm_getSize_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send _logUtil jm_putF_3 (JR.send _stringBuffer jm_toString_0) (HttpFileUploadUtil.jm_getInstance_0) "log()")))))) jp1)]))



