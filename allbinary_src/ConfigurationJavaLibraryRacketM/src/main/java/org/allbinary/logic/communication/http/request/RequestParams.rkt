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
  "../../../../../../java/util/Map.rkt"
  "../../../../../../java/util/Set.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_4)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./RequestData.rkt" (RequestData.jstatic_REQUEST RequestData.jstatic_PARAMETER)])
(provide (all-defined-out))

;Note: if request is destroyed or messed up this will not work. Use fileRequestParams
(define RequestParams%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.RequestParams")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_map JR.null])
    (field [f_KEY JR.null])
    (field [f_VALUE JR.null])
    (define/public (jm_setMap_1 _map)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_map this _map))))
    (define/public (jm_getMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_map this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_stringBuffer JR.null][_keys JR.null][_keyArray JR.null][_size JR.null][_key JR.null][_values JR.null][_i JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toXmlNode(document)" _e)
            (jreturn JR.null)))])
            (set! _node (JR.send _document jm_createElement_1 (RequestData.jstatic_REQUEST)))
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _keys (JR.send (JR.get-field f_map this) jm_keySet_0))
            (set! _keyArray (JR.send _keys jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _key (vector-ref _keyArray _i))
                (set! _values (JR.send (JR.get-field f_map this) jm_get_1 _key))
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_KEY this))
                (JR.send _stringBuffer jm_append_1 _key)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_VALUE this))
                (JR.send _stringBuffer jm_append_1 (vector-ref _values 0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "toXmlNode(document)")
                (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_4 _document (RequestData.jstatic_PARAMETER) (JR.copyString _key) (JR.copyString (vector-ref _values 0)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (jreturn _node)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null][_keys JR.null][_keyArray JR.null][_size JR.null][_stringBuffer JR.null][_key JR.null][_values JR.null][_i JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _keys (JR.send (JR.get-field f_map this) jm_keySet_0))
        (set! _keyArray (JR.send _keys jm_toArray_0))
        (set! _size (JR.length _keyArray))
        (set! _stringBuffer (StringMaker.jnew_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _key (vector-ref _keyArray _i))
            (set! _values (JR.send (JR.get-field f_map this) jm_get_1 _key))
            (JR.send _hashMap jm_put_2 (JR.copyString _key) (JR.copyString (vector-ref _values 0))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 "RequestParams: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_map this) jm_toString_0))
        (JR.send _stringBuffer jm_append_1 "\ntoHashMap: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _hashMap jm_toString_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "toHashMap()")
        (jreturn _hashMap))))))
(define (RequestParams.jclassValue) RequestParams%)
(JR.registerType "RequestParams" RequestParams%)

(define (RequestParams.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (set-field! f_KEY this "Key: ")
    (set-field! f_VALUE this " Value: ")
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "New RequestParams Size: 0" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (RequestParams.jnew_0)
  (define this (new RequestParams% [jclass "RequestParams"]))
  (RequestParams.jinit_0 this)
  this)

(define (RequestParams.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HttpServletRequest"))
         ((lambda (_request)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (set-field! f_KEY this "Key: ")
    (set-field! f_VALUE this " Value: ")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_map this (JR.send _request jm_getParameterMap_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "RequestParams Size: " (JR.str (JR.send (JR.send (JR.send this jm_getMap_0) jm_keySet_0) jm_size_0))) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))) jp1)]
        [else
         ((lambda (_pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (set-field! f_KEY this "Key: ")
    (set-field! f_VALUE this " Value: ")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_map this (JR.send (JR.send _pageContext jm_getRequest_0) jm_getParameterMap_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Request Params Size: " (JR.str (JR.send (JR.send (JR.send this jm_getMap_0) jm_keySet_0) jm_size_0))) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))) jp1)]))

(define (RequestParams.jnew_1 jp1)
  (define this (new RequestParams% [jclass "RequestParams"]))
  (RequestParams.jinit_1 this jp1)
  this)



