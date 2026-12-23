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
(lazy-require ["../../../../org/allbinary/logic/communication/http/file/upload/FileUploadData.rkt" (FileUploadData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil.rkt" (HttpFileUploadUtil.jm_log_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/HttpRequestUtil.rkt" (HttpRequestUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/MultipartRequestParams.rkt" (MultipartRequestParams.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/AbFileOutputStream.rkt" (AbFileOutputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/servlet/BlisketServletUtil.rkt" (BlisketServletUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define UploadFileServlet%
  (class HttpServlet%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.servlet.file.UploadFileServlet")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_requestHashMap JR.null])
    (field [f_fileName JR.null])
    (define/public (jm_processRequest_2 _request _response)
    (let ([_isError JR.null][_inputStream JR.null][_filePath JR.null][_hashMap JR.null][_authenticationHelper JR.null])
      (let/ec jreturn
        (set! _isError #f)
        (set! _inputStream JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processRequest()" _e)))
            (set! _isError #t)
            (JR.send _response jm_sendError_1 (HttpServletResponse.jstatic_SC_NOT_FOUND))))])
            (JR.send (BlisketServletUtil.jm_getInstance_0) jm_init_1 _request)
            (JR.set-field! f_requestHashMap this (JR.send (MultipartRequestParams.jnew_1 _request) jm_toHashMap_0))
            (set! _filePath (JR.send (JR.get-field f_requestHashMap this) jm_get_1 (JR.get-field f_UPLOAD_TO_FILE_PATH (FileUploadData.jm_getInstance_0))))
            (when (JR.null? _filePath)
                (begin
                (set! _isError #t)
                (JR.send _response jm_sendError_1 (HttpServletResponse.jstatic_SC_NOT_FOUND))
                (jreturn (void))))
            (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _authenticationHelper (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 _hashMap _request))
            (if (JR.send _authenticationHelper jm_isAuthenticated_0)
                (begin
                (if (JR.send (AuthenticationHelperUtil.jm_getInstance_0) jm_isAuthorized_2 _authenticationHelper _filePath)
                    (begin
                    (JR.send this jm_saveFile_1 _filePath)
                    (JR.send _response jm_setContentType_1 "text/plain")
                    (JR.send (JR.send _response jm_getOutputStream_0) jm_write_1 (JR.getBytes "OK!")))
                    (begin
                    (set! _isError #t)
                    (JR.send _response jm_sendError_2 (HttpServletResponse.jstatic_SC_UNAUTHORIZED) "You are not Authorized"))))
                (begin
                (set! _isError #t)
                (JR.send _response jm_sendError_2 (HttpServletResponse.jstatic_SC_UNAUTHORIZED) "Please Login")))))
            (lambda ()
            (when (not _isError)
                (begin
                (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 (JR.send _response jm_getOutputStream_0))))
            (when (not (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _inputStream))
                (begin
                (void))))))))
    (define/public (jm_saveFile_1 _filePath)
    (let ([_fileOutputStream JR.null][_fileItem JR.null][_file JR.null][_stringBuffer JR.null][_byteArray JR.null])
      (let/ec jreturn
        (set! _fileOutputStream JR.null)
        (dynamic-wind void (lambda () (begin
            (set! _fileItem (JR.send (JR.get-field f_requestHashMap this) jm_get_1 (JR.get-field f_FILE_DATA (FileUploadData.jm_getInstance_0))))
            (when (and (not (JR.null? _fileItem)) (> (JR.send _fileItem jm_getSize_0) 1))
                (begin
                (JR.set-field! f_fileName this (JR.send (HttpRequestUtil.jm_getInstance_0) jm_generateFileName_1 (JR.send _fileItem jm_getName_0)))
                (when (or (JR.endsWith _filePath "/") (JR.endsWith _filePath "\\"))
                    (begin
                    (set! _filePath (JR.concat _filePath (JR.get-field f_fileName this)))))
                (set! _file (AbFile.jm_createAbFile_1 (JR.concat (URLGLOBALS.jm_getWebappPath_0) _filePath)))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "Uploaded File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_fileName this))
                    (JR.send _stringBuffer jm_append_1 " New File: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getPath_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "saveFile()")))
                (HttpFileUploadUtil.jm_log_1 _fileItem)
                (set! _byteArray (JR.send _fileItem jm_get_0))
                (when (JR.send _file jm_isFile_0)
                    (begin
                    (JR.send _file jm_delete_0)
                    (JR.send _file jm_createNewFile_0)))
                (set! _fileOutputStream (AbFileOutputStream.jm_createFromAbFile_1 _file))
                (JR.send _fileOutputStream jm_write_1 _byteArray)))))
            (lambda ()
            (when (not (JR.null? _fileOutputStream))
                (begin
                (JR.send _fileOutputStream jm_close_0))))))))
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
        (jreturn "Upload Cloud Files"))))))
(define (UploadFileServlet.jclassValue) UploadFileServlet%)
(JR.registerType "UploadFileServlet" UploadFileServlet%)

(define (UploadFileServlet.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
  (void))
(define (UploadFileServlet.jnew_0)
  (define this (new UploadFileServlet% [jclass "UploadFileServlet"]))
  (UploadFileServlet.jinit_0 this)
  this)



