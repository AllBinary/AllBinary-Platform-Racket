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
;; package org.allbinary.servlet

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/io/ByteArrayOutputStream.rkt"
  "../../../java/io/IOException.rkt"
  "../../../java/io/InputStream.rkt")
(lazy-require ["../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/CloudStreamUtil.rkt" (CloudStreamUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./BlisketServletUtil.rkt" (BlisketServletUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define MagicalImageServlet%
  (class HttpServlet%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.servlet.MagicalImageServlet")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_processRequest_2 _request _response)
    (let ([_inputStream JR.null][_requestURI JR.null][_file JR.null][_outputStream JR.null][_byteArray JR.null])
      (let/ec jreturn
        (set! _inputStream JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processRequest()" _e)))))])
            (JR.send (BlisketServletUtil.jm_getInstance_0) jm_init_1 _request)
            (set! _requestURI (JR.send _request jm_getRequestURI_0))
            (set! _file (AbFile.jm_createAbFile_1 (JR.concat (URLGLOBALS.jm_getWebappPath_0) _requestURI)))
            (set! _inputStream (JR.send (CloudStreamUtil.jm_getInstance_0) jm_getFileAnyWhere_1 _file))
            (set! _outputStream (ByteArrayOutputStream.jnew_1 8000))
            (set! _byteArray (JR.send (StreamUtil.jm_getInstance_0) jm_getByteArray_3 _inputStream _outputStream (JR.newTypedArray #\B 0 16384)))
            (JR.send _response jm_setContentType_1 "image/jpeg;charset=utf-8")
            (JR.send (JR.send _response jm_getOutputStream_0) jm_write_1 _byteArray)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 (JR.send _response jm_getOutputStream_0))
            (when (not (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _inputStream))
                (begin
                (JR.send _response jm_sendError_1 (HttpServletResponse.jstatic_SC_NOT_FOUND)))))))))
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
        (jreturn "Serves Up Image From Local or Cloud"))))))
(define (MagicalImageServlet.jclassValue) MagicalImageServlet%)
(JR.registerType "MagicalImageServlet" MagicalImageServlet%)

(define (MagicalImageServlet.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (MagicalImageServlet.jnew_0)
  (define this (new MagicalImageServlet% [jclass "MagicalImageServlet"]))
  (MagicalImageServlet.jinit_0 this)
  this)



