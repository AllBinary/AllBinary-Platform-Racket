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
  "../../../../../../java/util/Enumeration.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./AbeHttpRequestInfoData.rkt" (AbeHttpRequestInfoData.jm_getInstance_0)])
(provide (all-defined-out))

(define AbeHttpRequestInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.AbeHttpRequestInfo")
    (field [f_NAME JR.null])
    (field [f_abeHttpRequestInfoData JR.null])
    (field [f_commonSeps JR.null])
    (field [f_httpUserAgent JR.null])
    (field [f_remoteAddress JR.null])
    (field [f_remoteHost JR.null])
    (field [f_remoteHostByAddr JR.null])
    (field [f_remotePort JR.null])
    (field [f_requestedFilePath JR.null])
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_HTTP_USER_AGENT (JR.get-field f_abeHttpRequestInfoData this)) (JR.get-field f_httpUserAgent this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_REMOTE_ADDRESS (JR.get-field f_abeHttpRequestInfoData this)) (JR.get-field f_remoteAddress this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_REMOTE_HOST (JR.get-field f_abeHttpRequestInfoData this)) (JR.get-field f_remoteHost this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_REMOTE_HOST_BY_ADDRESS (JR.get-field f_abeHttpRequestInfoData this)) (JR.get-field f_remoteHostByAddr this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_REMOTE_PORT (JR.get-field f_abeHttpRequestInfoData this)) (JR.get-field f_remotePort this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_REQUEST_FILE_PATH (JR.get-field f_abeHttpRequestInfoData this)) (JR.get-field f_requestedFilePath this))
        (jreturn _hashMap))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.get-field f_httpUserAgent this))
        (JR.send _vector jm_add_1 (JR.get-field f_remoteAddress this))
        (JR.send _vector jm_add_1 (JR.get-field f_remoteHost this))
        (JR.send _vector jm_add_1 (JR.get-field f_remoteHostByAddr this))
        (JR.send _vector jm_add_1 (JR.get-field f_remotePort this))
        (JR.send _vector jm_add_1 (JR.get-field f_requestedFilePath this))
        (jreturn _vector))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_NAME this)) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_HTTP_USER_AGENT (JR.get-field f_abeHttpRequestInfoData this))) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_httpUserAgent this)) jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_REMOTE_ADDRESS (JR.get-field f_abeHttpRequestInfoData this))) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_remoteAddress this)) jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_REMOTE_HOST (JR.get-field f_abeHttpRequestInfoData this))) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_remoteHost this)) jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_REMOTE_HOST_BY_ADDRESS (JR.get-field f_abeHttpRequestInfoData this))) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_remoteHostByAddr this)) jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_REMOTE_PORT (JR.get-field f_abeHttpRequestInfoData this))) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_remotePort this)) jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_REQUEST_FILE_PATH (JR.get-field f_abeHttpRequestInfoData this))) jm_append_1 (JR.get-field f_COLON_SEP (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_requestedFilePath this)) jm_toString_0)))))))
(define (AbeHttpRequestInfo.jclassValue) AbeHttpRequestInfo%)
(JR.registerType "AbeHttpRequestInfo" AbeHttpRequestInfo%)

(define (AbeHttpRequestInfo.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap"))
         ((lambda (_hashMap)
    (set-field! f_NAME this "AbeHttpRequestInfo")
    (set-field! f_abeHttpRequestInfoData this (AbeHttpRequestInfoData.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    
    
    
    
    
    
    (let ([_stringUtil JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.set-field! f_httpUserAgent this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.get-field f_HTTP_USER_AGENT (JR.get-field f_abeHttpRequestInfoData this)))))
        (JR.set-field! f_remoteAddress this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.get-field f_REMOTE_ADDRESS (JR.get-field f_abeHttpRequestInfoData this)))))
        (JR.set-field! f_remoteHost this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.get-field f_REMOTE_HOST (JR.get-field f_abeHttpRequestInfoData this)))))
        (JR.set-field! f_remoteHostByAddr this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.get-field f_REMOTE_HOST_BY_ADDRESS (JR.get-field f_abeHttpRequestInfoData this)))))
        (JR.set-field! f_remotePort this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.get-field f_REMOTE_PORT (JR.get-field f_abeHttpRequestInfoData this)))))
        (JR.set-field! f_requestedFilePath this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.get-field f_REQUEST_FILE_PATH (JR.get-field f_abeHttpRequestInfoData this)))))))) jp1)]
        [else
         ((lambda (_httpServletRequest)
    (set-field! f_NAME this "AbeHttpRequestInfo")
    (set-field! f_abeHttpRequestInfoData this (AbeHttpRequestInfoData.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    
    
    
    
    
    
    (let ([_stringUtil JR.null][_enumuration JR.null][_key JR.null][_value JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.set-field! f_httpUserAgent this (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _enumuration (JR.send _httpServletRequest jm_getHeaderNames_0))
        (let/ec jbreak (let jloop () (when (JR.send _enumuration jm_hasMoreElements_0)
                (let/ec jcontinue
            (set! _key (JR.send _enumuration jm_nextElement_0))
            (set! _value (JR.send _httpServletRequest jm_getHeader_1 _key))
            (when (>= (JR.indexOf _key "user") 0)
                (begin
                (JR.set-field! f_httpUserAgent this (JR.concat (JR.concat (JR.concat "key: " _key) " value: ") _value))))) (jloop))))
        (JR.set-field! f_remoteHostByAddr this (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.set-field! f_remoteAddress this (JR.send _httpServletRequest jm_getRemoteAddr_0))
        (JR.set-field! f_remoteHost this (JR.send _httpServletRequest jm_getRemoteHost_0))
        (JR.set-field! f_requestedFilePath this (JR.send _httpServletRequest jm_getServletPath_0))
        (JR.set-field! f_remotePort this (JR.str (JR.send _httpServletRequest jm_getRemotePort_0)))))) jp1)]))

(define (AbeHttpRequestInfo.jnew_1 jp1)
  (define this (new AbeHttpRequestInfo% [jclass "AbeHttpRequestInfo"]))
  (AbeHttpRequestInfo.jinit_1 this jp1)
  this)



