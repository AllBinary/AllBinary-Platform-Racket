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
;; package org.allbinary.logic.control.workflow.request

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/Calendar.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/util/Set.rkt"
  "../../../../../../java/lang/Long.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0 DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/control/workflow/WorkFlowData.rkt" (WorkFlowData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define BasicWorkFlow%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.request.BasicWorkFlow")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_workFlowDoc JR.null])
    (field [f_workFlowName JR.null])
    (field [f_storeName JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_workFlowName this)))))
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeName this)))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getName_0)))))
    (define/public (jm_toVector_0)
    (let ([_values JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _values (BasicArrayListD.jnew_0))
        (JR.send _values jm_add_1 (JR.get-field f_workFlowName this))
        (JR.send _values jm_add_1 (JR.get-field f_storeName this))
        (JR.send _values jm_add_1 (XmlDocumentHelper.jm_toString_1 (JR.get-field f_workFlowDoc this)))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _values jm_add_1 _time)
        (JR.send _values jm_add_1 _time)
        (jreturn _values))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0)) (JR.get-field f_workFlowName this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.get-field f_storeName this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_DATA (WorkFlowData.jm_getInstance_0)) (XmlDocumentHelper.jm_toString_1 (JR.get-field f_workFlowDoc this)))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _hashMap jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _time)
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_keySet JR.null][_node JR.null][_nameArray JR.null][_size JR.null][_name JR.null][_value JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toXmlNode()" _e)))
            (jreturn JR.null)))])
            (set! _hashMap (JR.send this jm_toHashMap_0))
            (set! _keySet (JR.send _hashMap jm_keySet_0))
            (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_WORKFLOW (WorkFlowData.jm_getInstance_0))))
            (set! _nameArray (JR.send _keySet jm_toArray_0))
            (set! _size (JR.length _nameArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _name (vector-ref _nameArray _index))
                (set! _value (JR.send _hashMap jm_get_1 _name))
                (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _node)))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toXmlDoc()" _e)))
            (jreturn JR.null)))])
            (jreturn (JR.get-field f_workFlowDoc this))))))
    (define/public (jm_isValid_0)
    (let ([_returnBoolean JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _returnBoolean #t)
            (when (JR.null? (JR.get-field f_workFlowName this))
                (begin
                (set! _returnBoolean #f)))
            (jreturn _returnBoolean)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Getting Validation Info")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (JR.null? (JR.get-field f_workFlowName this))
                (begin
                (JR.send _stringBuffer jm_append_1 "No WorkFlow name specified.")))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (BasicWorkFlow.jclassValue) BasicWorkFlow%)
(JR.registerType "BasicWorkFlow" BasicWorkFlow%)

(define (BasicWorkFlow.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ([_workFlowNode JR.null])
      (let/ec jreturn
        (JR.set-field! f_workFlowName this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (JR.set-field! f_workFlowDoc this (DomDocumentHelper.jm_create_0))
        (set! _workFlowNode (JR.send (JR.get-field f_workFlowDoc this) jm_createElement_1 (JR.get-field f_WORKFLOW (WorkFlowData.jm_getInstance_0))))
        (JR.send (JR.get-field f_workFlowDoc this) jm_appendChild_1 _workFlowNode))))
(define (BasicWorkFlow.jnew_0)
  (define this (new BasicWorkFlow% [jclass "BasicWorkFlow"]))
  (BasicWorkFlow.jinit_0 this)
  this)

(define (BasicWorkFlow.jinit_2 this _hashMap _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ([_weblisketSession JR.null][_requestHashMap JR.null])
      (let/ec jreturn
        (set! _weblisketSession (WeblisketSession.jnew_2 _hashMap _pageContext))
        (JR.set-field! f_storeName this (JR.send _weblisketSession jm_getStoreName_0))
        (set! _requestHashMap (JR.send (RequestParams.jnew_1 _pageContext) jm_toHashMap_0))
        (JR.set-field! f_workFlowName this (JR.send _requestHashMap jm_get_1 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0))))
        (JR.set-field! f_workFlowDoc this (DomDocumentHelper.jm_create_1 (JR.send _requestHashMap jm_get_1 (JR.get-field f_DATA (WorkFlowData.jm_getInstance_0))))))))
(define (BasicWorkFlow.jnew_2 _hashMap _pageContext)
  (define this (new BasicWorkFlow% [jclass "BasicWorkFlow"]))
  (BasicWorkFlow.jinit_2 this _hashMap _pageContext)
  this)

(define (BasicWorkFlow.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_workFlowName this (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0))))
        (JR.set-field! f_storeName this (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (JR.set-field! f_workFlowDoc this (DomDocumentHelper.jm_create_1 (JR.send _hashMap jm_get_1 (JR.get-field f_DATA (WorkFlowData.jm_getInstance_0))))))))
(define (BasicWorkFlow.jnew_1 _hashMap)
  (define this (new BasicWorkFlow% [jclass "BasicWorkFlow"]))
  (BasicWorkFlow.jinit_1 this _hashMap)
  this)



