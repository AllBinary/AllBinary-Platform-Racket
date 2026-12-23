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
  "../../../../../../../java/util/ArrayList.rkt"
  "../../../../../../../java/util/List.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/http/AbFileItemFactory.rkt" (AbFileItemFactory.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/apache/commons/fileupload/FileItemUtil.rkt" (FileItemUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./AbFileUpload.rkt" (AbFileUpload.jnew_1)])
(lazy-require ["./HttpFileUploadUtil.rkt" (HttpFileUploadUtil.jm_log_1)])
(lazy-require ["./AbFileItem.rkt" (AbFileItem.jnew_3)])
(provide (all-defined-out))

(define AbFileUploadFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getFileItemStreamList_1 _httpServletRequest)
    (let ([_fileUpload JR.null][_iterator JR.null][_items JR.null][_fileItemStream JR.null][_fileItem JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "get()" _e)))
            (raise _e)))])
            (set! _fileUpload (AbFileUpload.jnew_1 (AbFileItemFactory.jnew_0)))
            (set! _iterator (JR.send _fileUpload jm_getItemIterator_1 _httpServletRequest))
            (set! _items (ArrayList.jnew_0))
            (let/ec jbreak (let jloop () (when (JR.send _iterator jm_hasNext_0)
                    (let/ec jcontinue
                (set! _fileItemStream (JR.send _iterator jm_next_0))
                (HttpFileUploadUtil.jm_log_1 _fileItemStream)
                (set! _fileItem (AbFileItem.jnew_3 (JR.send _fileItemStream jm_getName_0) (JR.send _fileItemStream jm_getFieldName_0) (JR.send (FileItemUtil.jm_getInstance_0) jm_getBytes_1 _fileItemStream)))
                (JR.send _items jm_add_1 _fileItem)) (jloop))))
            (jreturn _items)))))
    (define/public (jm_getFileItemList_1 _httpServletRequest)
    (let ([_abFileUpload JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "get()" _e)))
            (raise _e)))])
            (set! _abFileUpload (AbFileUpload.jnew_1 (AbFileItemFactory.jnew_0)))
            (jreturn (JR.send _abFileUpload jm_parseRequest_1 _httpServletRequest))))))))
(define (AbFileUploadFactory.jclassValue) AbFileUploadFactory%)
(JR.registerType "AbFileUploadFactory" AbFileUploadFactory%)

(define AbFileUploadFactory.jcell_instance 'jnone)
(define (AbFileUploadFactory.jstatic_instance)
  (when (eq? AbFileUploadFactory.jcell_instance 'jnone) (set! AbFileUploadFactory.jcell_instance (AbFileUploadFactory.jnew_0)))
  AbFileUploadFactory.jcell_instance)
(define (AbFileUploadFactory.jsetstatic_instance value) (set! AbFileUploadFactory.jcell_instance value))

(define (AbFileUploadFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AbFileUploadFactory.jnew_0)
  (define this (new AbFileUploadFactory% [jclass "AbFileUploadFactory"]))
  (AbFileUploadFactory.jinit_0 this)
  this)

(define (AbFileUploadFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileUploadFactory.jstatic_instance)))))



