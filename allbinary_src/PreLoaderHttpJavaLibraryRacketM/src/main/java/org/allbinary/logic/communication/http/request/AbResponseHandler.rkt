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
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define AbResponseHandler%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.AbResponseHandler")
    (field [f_logUtil JR.null])))
(define (AbResponseHandler.jclassValue) AbResponseHandler%)
(JR.registerType "AbResponseHandler" AbResponseHandler%)

(define (AbResponseHandler.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AbResponseHandler.jnew_0)
  (define this (new AbResponseHandler% [jclass "AbResponseHandler"]))
  (AbResponseHandler.jinit_0 this)
  this)

(define (AbResponseHandler.jm_sendJspTagRedirect_2 _pageContext _e)
    (let ([_logUtil JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LICENSINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" _e)))
            (raise (JspTagException.jnew_0))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" _e)))
            (AbResponseHandler.jm_sendRedirect_2 _pageContext (JR.get-field f_ERRORPAGE (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))))))

(define (AbResponseHandler.jm_sendServletRedirect_2 _pageContext _e)
    (let ([_logUtil JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LICENSINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" _e)))
            (raise (ServletException.jnew_0))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" _e)))
            (AbResponseHandler.jm_sendRedirect_2 _pageContext (JR.get-field f_ERRORPAGE (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))))))

(define (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 _pageContext _e)
    (let ([_logUtil JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LICENSINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 "Exception in Redirect Handling" "AbResponseHandler" "sendJspTagLicensingRedirect" _e)))
            (raise (JspTagException.jnew_0))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 "Licensing Exception" "AbResponseHandler" "sendJspTagLicensingRedirect()" _e)))
            (AbResponseHandler.jm_sendRedirect_2 _pageContext (JR.get-field f_LICENSEERRORPAGE (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))))))

(define (AbResponseHandler.jm_sendServletLicensingRedirect_2 _pageContext _e)
    (let ([_logUtil JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LICENSINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 "Exception in Redirect Handling" "AbResponseHandler" "sendServletLicensingRedirect" _e)))
            (raise (ServletException.jnew_0))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 "Licensing Exception" "AbResponseHandler" "sendServletLicensingRedirect()" _e)))
            (AbResponseHandler.jm_sendRedirect_2 _pageContext (JR.get-field f_LICENSEERRORPAGE (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))))))

(define (AbResponseHandler.jm_sendRedirect_2 _pageContext _page)
    (let ([_request JR.null][_response JR.null][_requestDispatcher JR.null])
      (let/ec jreturn
        (set! _request (JR.send _pageContext jm_getRequest_0))
        (set! _response (JR.send _pageContext jm_getResponse_0))
        (set! _requestDispatcher (JR.send _request jm_getRequestDispatcher_1 _page))
        (if (JR.send _response jm_isCommitted_0)
            (begin
            (JR.send _response jm_sendRedirect_1 _page))
            (begin
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.send _pageContext jm_getOut_0) jm_print_1 (JR.concat "Error: " _page))))])
                (JR.send _requestDispatcher jm_forward_2 _request _response)))))))



