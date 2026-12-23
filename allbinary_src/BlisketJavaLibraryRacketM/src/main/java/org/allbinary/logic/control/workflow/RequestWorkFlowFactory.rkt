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
;; package org.allbinary.logic.control.workflow

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../org/allbinary/data/tables/workflow/WorkFlowEntityFactory.rkt" (WorkFlowEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["./WorkFlowData.rkt" (WorkFlowData.jm_getInstance_0)])
(provide (all-defined-out))

(define RequestWorkFlowFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.RequestWorkFlowFactory")))
(define (RequestWorkFlowFactory.jclassValue) RequestWorkFlowFactory%)
(JR.registerType "RequestWorkFlowFactory" RequestWorkFlowFactory%)

(define (RequestWorkFlowFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (RequestWorkFlowFactory.jnew_0)
  (define this (new RequestWorkFlowFactory% [jclass "RequestWorkFlowFactory"]))
  (RequestWorkFlowFactory.jinit_0 this)
  this)

(define (RequestWorkFlowFactory.jm_getInstance_4 _request _response _servletConfig _servletContext)
    (let ([_httpRequest JR.null][_requestCommand JR.null][_index JR.null][_storeName JR.null][_requestName JR.null])
      (let/ec jreturn
        (set! _httpRequest _request)
        (set! _requestCommand (JR.send _httpRequest jm_getPathInfo_0))
        (set! _index (JR.indexOf _requestCommand (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
        (set! _storeName (JR.substring _requestCommand 0 _index))
        (set! _requestName (JR.substring _requestCommand _index (string-length _requestCommand)))
        (jreturn (JR.send (JR.send (WorkFlowEntityFactory.jm_getInstance_0) jm_create2_0) jm_get_2 _requestName _storeName)))))

(define (RequestWorkFlowFactory.jm_getInstance_2 _hashMap _pageContext)
    (let ([_workFlowName JR.null][_weblisketSession JR.null][_storeName JR.null])
      (let/ec jreturn
        (set! _workFlowName (JR.send (JR.send _pageContext jm_getRequest_0) jm_getParameter_1 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0))))
        (set! _weblisketSession (WeblisketSession.jnew_2 _hashMap _pageContext))
        (set! _storeName (JR.send _weblisketSession jm_getStoreName_0))
        (jreturn (JR.send (JR.send (WorkFlowEntityFactory.jm_getInstance_0) jm_create2_0) jm_get_2 _workFlowName _storeName)))))



