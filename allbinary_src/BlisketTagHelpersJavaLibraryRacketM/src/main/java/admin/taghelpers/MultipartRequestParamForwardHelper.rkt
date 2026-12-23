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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt")
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_ADMINCOMMAND)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./InventoryItemViewParentTagHelper.rkt" (InventoryItemViewParentTagHelper.jm_getInstance_0)])
(provide (all-defined-out))

(define MultipartRequestParamForwardHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.MultipartRequestParamForwardHelper")
    (field [f_logUtil JR.null])
    (field [f_pageContext JR.null])
    (field [f_requestMapInterface JR.null])
    (field [f_page JR.null])
    (field [f_command JR.null])
    (field [f_paramVector JR.null])
    (define/public (jm_forward_0)
    (let ([_params JR.null][_stringBuffer JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "forward()" _e)))))])
            (when (JR.send this jm_shouldForward_0)
                (begin
                (set! _params (JR.send this jm_getParams_0))
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_page this))
                (JR.send _stringBuffer jm_append_1 _params)
                (JR.send (JR.get-field f_pageContext this) jm_forward_1 (JR.send _stringBuffer jm_toString_0))))))))
    (define/public (jm_getParams_0)
    (let ([_commonSeps JR.null][_AMP JR.null][_QUESTION JR.null][_EQUALS JR.null][_hashMap JR.null][_stringBuffer JR.null][_size JR.null][_key JR.null][_value JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _AMP (JR.get-field f_AMPERSAND _commonSeps))
        (set! _QUESTION (JR.get-field f_QUESTION _commonSeps))
        (set! _EQUALS (JR.get-field f_EQUALS _commonSeps))
        (set! _hashMap (JR.send (JR.get-field f_requestMapInterface this) jm_getRequestHashMap_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _size (JR.send (JR.get-field f_paramVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _key (JR.send (JR.get-field f_paramVector this) jm_get_1 _index))
            (set! _value (JR.send _hashMap jm_get_1 _key))
            (if (not (= _index 0))
                (begin
                (JR.send _stringBuffer jm_append_1 _AMP))
                (begin
                (JR.send _stringBuffer jm_append_1 _QUESTION)))
            (JR.send _stringBuffer jm_append_1 _key)
            (JR.send _stringBuffer jm_append_1 _EQUALS)
            (JR.send _stringBuffer jm_append_1 _value))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_shouldForward_0)
    (let ([_hashMap JR.null][_requestCommand JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (JR.get-field f_requestMapInterface this) jm_getRequestHashMap_0))
        (set! _requestCommand (JR.send _hashMap jm_get_1 (GLOBALS2.jstatic_ADMINCOMMAND)))
        (when (or (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_command this)) (and (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _requestCommand)) (eq? (JR.compareTo (JR.get-field f_command this) _requestCommand) 0)))
            (begin
            (jreturn #t)))
        (jreturn #f))))))
(define (MultipartRequestParamForwardHelper.jclassValue) MultipartRequestParamForwardHelper%)
(JR.registerType "MultipartRequestParamForwardHelper" MultipartRequestParamForwardHelper%)

(define (MultipartRequestParamForwardHelper.jinit_5 this _parentHelperTag _page _command _paramVector _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pageContext this _pageContext)
        (JR.set-field! f_page this _page)
        (JR.set-field! f_command this _command)
        (JR.set-field! f_paramVector this _paramVector)
        (JR.set-field! f_requestMapInterface this (JR.send (InventoryItemViewParentTagHelper.jm_getInstance_0) jm_getRequestMapInterface_1 _parentHelperTag)))))
(define (MultipartRequestParamForwardHelper.jnew_5 _parentHelperTag _page _command _paramVector _pageContext)
  (define this (new MultipartRequestParamForwardHelper% [jclass "MultipartRequestParamForwardHelper"]))
  (MultipartRequestParamForwardHelper.jinit_5 this _parentHelperTag _page _command _paramVector _pageContext)
  this)



