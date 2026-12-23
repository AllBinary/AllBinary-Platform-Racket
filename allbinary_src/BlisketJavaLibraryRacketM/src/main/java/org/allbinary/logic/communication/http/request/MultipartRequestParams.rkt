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
;; package org.allbinary.logic.communication.http.request

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/util/List.rkt"
  "./RequestParams.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/file/upload/AbFileUploadFactory.rkt" (AbFileUploadFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./RequestParams.rkt"))

(define MultipartRequestParams%
  (class RequestParams%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.MultipartRequestParams")
    (inherit/super jm_setMap_1)
    (field [f_special #f])
    (define/public (jm_setSpecial_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special this #t))))
    (define/public (jm_processMultipartRequest_1 _request)
    (let ([_specialRequest JR.null][_multipartRequestList JR.null][_fileItemArray JR.null][_size JR.null][_fileItem JR.null][_name JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "InvalidContentTypeException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Using Normal RequestParams" this "processMultipartRequest()")))
            (super jm_setMap_1 (JR.send _request jm_getParameterMap_0))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUESTERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Should Not Occur" this "processMultipartRequest()")))
            (super jm_setMap_1 (JR.send _request jm_getParameterMap_0))))])
            (set! _specialRequest (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _multipartRequestList (JR.send (AbFileUploadFactory.jm_getInstance_0) jm_getFileItemStreamList_1 _request))
            (when (not (JR.null? _multipartRequestList))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "FileItem List Size: " (JR.str (JR.send _multipartRequestList jm_size_0))) this "processMultipartRequest()")))
                (set! _fileItemArray (JR.send _multipartRequestList jm_toArray_0))
                (set! _size (JR.length _fileItemArray))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _fileItem (vector-ref _fileItemArray _index))
                    (set! _name (JR.send _fileItem jm_getName_0))
                    (if (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _name)
                        (begin
                        (JR.send _specialRequest jm_put_2 (JR.send _fileItem jm_getFieldName_0) (JR.send _fileItem jm_getString_0)))
                        (begin
                        (JR.send _specialRequest jm_put_2 (JR.send _fileItem jm_getFieldName_0) _fileItem))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Special Request Data: " (JR.send _specialRequest jm_toString_0)) this "processMultipartRequest()")))
                (JR.send this jm_setSpecial_0)
                (JR.send this jm_setMap_1 _specialRequest)))))))
    (define/override (jm_toHashMap_0)
    (let ()
      (let/ec jreturn
        (if (JR.get-field f_special this)
            (begin
            (jreturn (JR.send this jm_getMap_0)))
            (begin
            (jreturn (super jm_toHashMap_0)))))))))
(define (MultipartRequestParams.jclassValue) MultipartRequestParams%)
(JR.registerType "MultipartRequestParams" MultipartRequestParams%)

(JR.registerClass! MultipartRequestParams% RequestParams% #f)

(define (MultipartRequestParams.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HttpServletRequest"))
         ((lambda (_request)
  (RequestParams.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_special this #f)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_processMultipartRequest_1 _request)))) jp1)]
        [else
         ((lambda (_pageContext)
  (RequestParams.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_special this #f)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_processMultipartRequest_1 (JR.send _pageContext jm_getRequest_0))))) jp1)]))

(define (MultipartRequestParams.jnew_1 jp1)
  (JR.clinitChain RequestParams%)
  (define this (new MultipartRequestParams% [jclass "MultipartRequestParams"]))
  (MultipartRequestParams.jinit_1 this jp1)
  this)



