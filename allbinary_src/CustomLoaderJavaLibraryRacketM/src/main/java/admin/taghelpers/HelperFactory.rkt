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
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define HelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.HelperFactory")
    (field [f_logUtil JR.null])))
(define (HelperFactory.jclassValue) HelperFactory%)
(JR.registerType "HelperFactory" HelperFactory%)

(define (HelperFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (HelperFactory.jnew_0)
  (define this (new HelperFactory% [jclass "HelperFactory"]))
  (HelperFactory.jinit_0 this)
  this)

(define (HelperFactory.jm_getInstance_5 jp1 jp2 jp3 jp4 jp5)
      (cond
        [(and (JR.namedInstance? jp1 "AbeClientInformationInterface") (or (JR.null? jp2) (string? jp2)) (or (JR.null? jp3) (string? jp3)) (JR.namedInstance? jp4 "HashMap") (JR.namedInstance? jp5 "HttpServletRequest"))
         ((lambda (_abeClientInformation _factoryName _className _hashMap _httpServletRequest)
    (let ([_logUtil JR.null][_params JR.null][_classes JR.null][_abeFactory JR.null][_anyType JR.null][_error JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error (JR.concat (JR.concat (JR.concat "Failed To Get Instance Args: HashMap=" (JR.send _hashMap jm_toString_0)) " HttpServletRequest=") (JR.str _httpServletRequest)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 _error (JR.concat _factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed To Get Instance")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 _error (JR.concat _factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" _e)))
            (jreturn JR.null)))])
            (set! _params (JR.newArray JR.null 2))
            (set! _classes (JR.newArray JR.null 2))
            (set! _abeFactory (AbeFactory.jm_getInstance_0))
            (vector-set! _classes 0 (JR.javaClass _hashMap))
            (vector-set! _classes 1 (JR.send _abeFactory jm_getClass_2 _abeClientInformation "javax.servlet.http.HttpServletRequest"))
            (vector-set! _params 0 _hashMap)
            (vector-set! _params 1 _httpServletRequest)
            (set! _anyType (JR.send _abeFactory jm_getInstance_4 _abeClientInformation _className _classes _params))
            (jreturn _anyType))))) jp1 jp2 jp3 jp4 jp5)]
        [else
         ((lambda (_abeClientInformation _factoryName _className _hashMap _pageContext)
    (let ([_logUtil JR.null][_params JR.null][_classes JR.null][_abeFactory JR.null][_anyType JR.null][_error JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _error (JR.concat (JR.concat (JR.concat "Failed To Get Instance Args: HashMap=" (JR.send _hashMap jm_toString_0)) " PageContext=") (JR.str _pageContext)))
                (JR.send _logUtil jm_put_4 _error (JR.concat _factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) (JR.concat _factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" _e)))
            (jreturn JR.null)))])
            (set! _params (JR.newArray JR.null 2))
            (set! _classes (JR.newArray JR.null 2))
            (set! _abeFactory (AbeFactory.jm_getInstance_0))
            (vector-set! _classes 0 (JR.javaClass _hashMap))
            (vector-set! _classes 1 (JR.send _abeFactory jm_getClass_2 _abeClientInformation "javax.servlet.jsp.PageContext"))
            (vector-set! _params 0 _hashMap)
            (vector-set! _params 1 _pageContext)
            (set! _anyType (JR.send _abeFactory jm_getInstance_4 _abeClientInformation _className _classes _params))
            (jreturn _anyType))))) jp1 jp2 jp3 jp4 jp5)]))

(define (HelperFactory.jm_getInstance_6 _abeClientInformation _factoryName _className _hashMap _specialhashMap _pageContext)
    (let ([_logUtil JR.null][_params JR.null][_classes JR.null][_abeFactory JR.null][_anyType JR.null][_error JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _error (JR.concat (JR.concat (JR.concat "Failed To Get Instance Args: HashMap=" (JR.send _hashMap jm_toString_0)) " PageContext=") (JR.str _pageContext)))
                (JR.send _logUtil jm_put_4 _error (JR.concat _factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) (JR.concat _factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" _e)))
            (jreturn JR.null)))])
            (set! _params (JR.newArray JR.null 3))
            (set! _classes (JR.newArray JR.null 3))
            (set! _abeFactory (AbeFactory.jm_getInstance_0))
            (vector-set! _classes 0 (JR.javaClass _hashMap))
            (vector-set! _classes 1 (JR.javaClass _specialhashMap))
            (vector-set! _classes 2 (JR.send _abeFactory jm_getClass_2 _abeClientInformation "javax.servlet.jsp.PageContext"))
            (vector-set! _params 0 _hashMap)
            (vector-set! _params 1 _specialhashMap)
            (vector-set! _params 2 _pageContext)
            (set! _anyType (JR.send _abeFactory jm_getInstance_4 _abeClientInformation _className _classes _params))
            (jreturn _anyType)))))

(define (HelperFactory.jm_getInstance_3 _abeClientInformation _factoryName _className)
    (let ([_logUtil JR.null][_anyType JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) (JR.concat _factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) (JR.concat _factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" _e)))
            (jreturn JR.null)))])
            (set! _anyType (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_2 _abeClientInformation _className))
            (jreturn _anyType)))))



