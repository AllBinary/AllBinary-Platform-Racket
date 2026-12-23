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
;; package org.allbinary.logic.visual.transform.data

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./TransformHttpRequestDocument.rkt")
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontViewFactory.rkt" (StoreFrontViewFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TransformHttpRequestDocument.rkt"))

(define TransformStoreDocument%
  (class TransformHttpRequestDocument%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.data.TransformStoreDocument")))
(define (TransformStoreDocument.jclassValue) TransformStoreDocument%)
(JR.registerType "TransformStoreDocument" TransformStoreDocument%)

(JR.registerClass! TransformStoreDocument% TransformHttpRequestDocument% #f)

(define (TransformStoreDocument.jinit_2 this _pageContext _weblisketSession)
  (TransformHttpRequestDocument.jinit_2 this _pageContext _weblisketSession)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ([_storeName JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _storeName (JR.send _weblisketSession jm_getStoreName_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Using Session StoreName: " _storeName) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
            (JR.send (JR.send this jm_getBaseNode_0) jm_appendChild_1 (JR.send (StoreFrontViewFactory.jm_getInstance_1 _storeName) jm_toXmlNode_1 (JR.send this jm_getDoc_0)))
            (JR.send (JR.send this jm_getBaseNode_0) jm_appendChild_1 (JR.send (RequestParams.jnew_1 (JR.send _pageContext jm_getRequest_0)) jm_toXmlNode_1 (JR.send this jm_getDoc_0)))))))
(define (TransformStoreDocument.jnew_2 _pageContext _weblisketSession)
  (JR.clinitChain TransformHttpRequestDocument%)
  (define this (new TransformStoreDocument% [jclass "TransformStoreDocument"]))
  (TransformStoreDocument.jinit_2 this _pageContext _weblisketSession)
  this)

(define (TransformStoreDocument.jinit_1 this _searchRequest)
  (TransformHttpRequestDocument.jinit_1 this _searchRequest)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (JR.send (JR.send this jm_getBaseNode_0) jm_appendChild_1 (JR.send (StoreFrontViewFactory.jm_getInstance_1 (JR.send (JR.send _searchRequest jm_getStoreFront_0) jm_getName_0)) jm_toXmlNode_1 (JR.send this jm_getDoc_0)))
            (JR.send (JR.send this jm_getBaseNode_0) jm_appendChild_1 (JR.send (JR.send _searchRequest jm_getParams_0) jm_getParamsNode_1 (JR.send this jm_getDoc_0)))))))
(define (TransformStoreDocument.jnew_1 _searchRequest)
  (JR.clinitChain TransformHttpRequestDocument%)
  (define this (new TransformStoreDocument% [jclass "TransformStoreDocument"]))
  (TransformStoreDocument.jinit_1 this _searchRequest)
  this)



