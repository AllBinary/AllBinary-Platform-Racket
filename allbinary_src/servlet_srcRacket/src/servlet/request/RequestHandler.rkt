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
;; package servlet.request

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/io/PrintWriter.rkt"
  "../../java/io/IOException.rkt"
  "./HttpServlet.rkt")
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/control/workflow/RequestWorkFlowFactory.rkt" (RequestWorkFlowFactory.jm_getInstance_4)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../abcs/globals/URLGLOBALS.rkt" (URLGLOBALS.jstatic_LICENSEERRORPAGE URLGLOBALS.jstatic_ERRORPAGE)])
(provide (all-defined-out))

(define RequestHandler%
  (class HttpServlet%
    (super-new)
    (define/override (jm_getClass_0) "servlet.request.RequestHandler")
    (field [f_logUtil JR.null])
    (define/override (jm_init_1 _config)
    (let ()
      (let/ec jreturn
        (super jm_init_1 _config))))
    (define/public (jm_destroy_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processRequest_2 _request _response)
    (let ([_out JR.null][_workflowInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SERVLETERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Servlet LicensingException" this "processRequest()" _e)))
            (JR.send _response jm_sendRedirect_1 (URLGLOBALS.jstatic_LICENSEERRORPAGE))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SERVLETERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Servlet Exception" this "processRequest()" _e)))
            (JR.send _response jm_sendRedirect_1 (URLGLOBALS.jstatic_ERRORPAGE))))])
            (JR.send _response jm_setContentType_1 "text/html")
            (set! _out (JR.send _response jm_getWriter_0))
            (set! _workflowInterface (RequestWorkFlowFactory.jm_getInstance_4 _request _response (JR.send this jm_getServletConfig_0) (JR.send this jm_getServletContext_0)))
            (when (not (JR.null? _workflowInterface))
                (begin
                (JR.send _out jm_print_1 (JR.send _workflowInterface jm_process_0))))
            (JR.send _out jm_flush_0)
            (JR.send _out jm_close_0)))))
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
        (jreturn "WorkFlow Request Handler"))))))
(define (RequestHandler.jclassValue) RequestHandler%)
(JR.registerType "RequestHandler" RequestHandler%)

(define (RequestHandler.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (RequestHandler.jnew_0)
  (define this (new RequestHandler% [jclass "RequestHandler"]))
  (RequestHandler.jinit_0 this)
  this)



