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
;; package org.allbinary.servlet.file

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/io/InputStream.rkt"
  "../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../admin/taghelpers/AuthenticationHelperFactory.rkt" (AuthenticationHelperFactory.jnew_0)])
(lazy-require ["../../../../admin/taghelpers/AuthenticationHelperUtil.rkt" (AuthenticationHelperUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/CloudStreamUtil.rkt" (CloudStreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/servlet/BlisketServletUtil.rkt" (BlisketServletUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define DownloadFileServlet%
  (class HttpServlet%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.servlet.file.DownloadFileServlet")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_DOWNLOAD JR.null])
    (field [f_DEFAULT_BUFFER_SIZE 0])
    (define/public (jm_processRequest_2 _request _response)
    (let ([_inputStream JR.null][_requestPath JR.null][_beginIndex JR.null][_filePath JR.null][_file JR.null][_hashMap JR.null][_authenticationHelper JR.null][_contentType JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _inputStream JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processRequest()" _e)))
            (JR.send _response jm_sendError_1 (HttpServletResponse.jstatic_SC_NOT_FOUND))))])
            (JR.send (BlisketServletUtil.jm_getInstance_0) jm_init_1 _request)
            (set! _requestPath (JR.send _request jm_getRequestURI_0))
            (when (JR.null? _requestPath)
                (begin
                (JR.send _response jm_sendError_1 (HttpServletResponse.jstatic_SC_NOT_FOUND))
                (jreturn (void))))
            (set! _beginIndex (JR.indexOf _requestPath (JR.get-field f_DOWNLOAD this)))
            (set! _filePath (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (if (>= _beginIndex 0)
                (begin
                (set! _filePath (JR.substring _requestPath (JR.i32 (+ _beginIndex (string-length (JR.get-field f_DOWNLOAD this)))))))
                (begin
                (JR.send _response jm_sendError_1 (HttpServletResponse.jstatic_SC_NOT_FOUND))))
            (set! _file (AbFile.jm_createAbFile_1 (JR.concat (URLGLOBALS.jm_getWebappPath_0) _filePath)))
            (when (not (JR.send _file jm_exists_0))
                (begin
                (JR.send _response jm_sendError_1 (HttpServletResponse.jstatic_SC_NOT_FOUND))
                (jreturn (void))))
            (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _authenticationHelper (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 _hashMap _request))
            (if (JR.send _authenticationHelper jm_isAuthenticated_0)
                (begin
                (if (JR.send (AuthenticationHelperUtil.jm_getInstance_0) jm_isAuthorized_2 _authenticationHelper _filePath)
                    (begin
                    (set! _inputStream (JR.send (CloudStreamUtil.jm_getInstance_0) jm_getFile_1 _file))
                    (set! _contentType (JR.send (JR.send this jm_getServletContext_0) jm_getMimeType_1 (JR.send _file jm_getName_0)))
                    (when (JR.null? _contentType)
                        (begin
                        (set! _contentType "application/octet-stream")))
                    (JR.send _response jm_reset_0)
                    (JR.send _response jm_setBufferSize_1 (JR.get-field f_DEFAULT_BUFFER_SIZE this))
                    (JR.send _response jm_setContentType_1 _contentType)
                    (JR.send _response jm_setHeader_2 "Content-Length" (JR.str (JR.valueCall _file 'jm_length_0)))
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "attachment; filename=\"")
                    (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getName_0))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_QUOTE (CommonSeps.jm_getInstance_0)))
                    (JR.send _response jm_setHeader_2 "Content-Disposition" (JR.send _stringBuffer jm_toString_0))
                    (JR.send (StreamUtil.jm_getInstance_0) jm_get_3 _inputStream (JR.send _response jm_getOutputStream_0) (JR.newTypedArray #\B 0 16348)))
                    (begin
                    (JR.send _response jm_sendError_2 (HttpServletResponse.jstatic_SC_UNAUTHORIZED) "You are not Authorized"))))
                (begin
                (JR.send _response jm_sendError_2 (HttpServletResponse.jstatic_SC_UNAUTHORIZED) "Please Login")))))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 (JR.send _response jm_getOutputStream_0))
            (when (not (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _inputStream))
                (begin
                (void))))))))
    (define/public (jm_doGet_2 _request _response)
    (let ()
      (let/ec jreturn
        (JR.send this jm_processRequest_2 _request _response))))
    (define/public (jm_doPost_2 _request _response)
    (let ()
      (let/ec jreturn
        (JR.send this jm_processRequest_2 _request _response))))
    (define/public (jm_getServletInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn "Serves Up Cloud Files"))))))
(define (DownloadFileServlet.jclassValue) DownloadFileServlet%)
(JR.registerType "DownloadFileServlet" DownloadFileServlet%)

(define (DownloadFileServlet.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_DOWNLOAD this "download")
    (set-field! f_DEFAULT_BUFFER_SIZE this 16384)
  (void))
(define (DownloadFileServlet.jnew_0)
  (define this (new DownloadFileServlet% [jclass "DownloadFileServlet"]))
  (DownloadFileServlet.jinit_0 this)
  this)



