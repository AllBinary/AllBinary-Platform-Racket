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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "./TransformInfo.rkt"
  "./TransformInfoHttpInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/business/context/AbContext.rkt" (AbContext.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/sql/AbSqlData.rkt" (AbSqlData.jstatic_MAXBLOB)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig.rkt" (TransformInfoObjectConfig.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfo.rkt"))
(provide (all-from-out "./TransformInfoHttpInterface.rkt"))

(define TransformInfoHttp%
  (class TransformInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttp")
    (field [f_abContext JR.null])
    (define/public (jm_set_1 _hashMap)
    (let ([_transformInfoData JR.null][_stringValidationUtil JR.null][_objectConfigString JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties HashMap: " (JR.send _hashMap jm_toString_0)) this "set()")))
        (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
        (JR.send this jm_setName_1 (JR.send _hashMap jm_get_1 (JR.get-field f_NAME _transformInfoData)))
        (JR.send this jm_setStoreName_1 (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (JR.send this jm_setObjectFile_1 (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTFILENAME _transformInfoData)))
        (JR.send this jm_setObject_1 (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECT _transformInfoData)))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (set! _objectConfigString (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTCONFIG _transformInfoData)))
        (if (JR.send _stringValidationUtil jm_isValidRequired_3 _objectConfigString 10 (AbSqlData.jstatic_MAXBLOB))
            (begin
            (JR.send this jm_setObjectConfig_1 _objectConfigString))
            (begin
            (JR.send this jm_setObjectConfig_1 (JR.send (TransformInfoObjectConfig.jnew_1 this) jm_toString_0))))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTCONFIGFILENAME _transformInfoData))))
            (begin
            (JR.send this jm_setObjectConfigFile_1 (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTCONFIGFILENAME _transformInfoData)))))
        (JR.send this jm_setTemplateFile_1 (JR.send _hashMap jm_get_1 (JR.get-field f_TEMPLATEFILENAME _transformInfoData)))
        (JR.send this jm_setTemplate_1 (JR.send _hashMap jm_get_1 (JR.get-field f_TEMPLATE _transformInfoData)))
        (JR.send this jm_setDataFile_1 (JR.send _hashMap jm_get_1 (JR.get-field f_DATAFILENAME _transformInfoData)))
        (JR.send this jm_setData_1 (JR.send _hashMap jm_get_1 (JR.get-field f_DATA _transformInfoData)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send this jm_log_0) this "set()"))))))
    (define/public (jm_getWeblisketSession_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_abContext this) jm_getWeblisketSession_0)))))
    (define/public (jm_getPageContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_abContext this) jm_getPageContext_0)))))
    (define/public (jm_getPropertiesHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_abContext this) jm_getPropertiesHashMap_0)))))
    (define/override (jm_getTemplateFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) (JR.send this jm_getTemplateFile_0))))))
    (define/override (jm_getObjectConfigFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) (JR.send this jm_getObjectConfigFile_0))))))
    (define/override (jm_getDataFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) (JR.send this jm_getDataFile_0))))))))
(define (TransformInfoHttp.jclassValue) TransformInfoHttp%)
(JR.registerType "TransformInfoHttp" TransformInfoHttp%)

(JR.registerClass! TransformInfoHttp% TransformInfo% #f)

(define (TransformInfoHttp.jinit_3 this jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap") (JR.namedInstance? jp2 "PageContext") (boolean? jp3))
         ((lambda (_propertiesHashMap _pageContext _crud)
  (TransformInfo.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abContext this (AbContext.jnew_2 _propertiesHashMap _pageContext))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties HashMap: " (JR.send _propertiesHashMap jm_toString_0)) this "Constructor(HashMap, PageContext, boolean)")))
        (JR.send this jm_override_1 _propertiesHashMap)))) jp1 jp2 jp3)]
        [(and (JR.namedInstance? jp1 "HttpServletRequest") (JR.namedInstance? jp2 "HashMap") (JR.namedInstance? jp3 "PageContext"))
         ((lambda (_request _propertiesHashMap _pageContext)
  (TransformInfo.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abContext this (AbContext.jnew_2 _propertiesHashMap _pageContext))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties HashMap: " (JR.send _propertiesHashMap jm_toString_0)) this "Constructor(HttpServletRequest, HashMap, PageContext)")))
        (JR.send this jm_set_1 (JR.send (RequestParams.jnew_1 _request) jm_toHashMap_0))
        (JR.send this jm_override_1 _propertiesHashMap)))) jp1 jp2 jp3)]
        [else
         ((lambda (_databaseHashMap _propertiesHashMap _pageContext)
  (TransformInfo.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abContext this (AbContext.jnew_2 _propertiesHashMap _pageContext))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties HashMap: " (JR.send _propertiesHashMap jm_toString_0)) this "Constructor(HashMap, HashMap, PageContext)")))
        (JR.send this jm_set_1 _databaseHashMap)))) jp1 jp2 jp3)]))

(define (TransformInfoHttp.jnew_3 jp1 jp2 jp3)
  (JR.clinitChain TransformInfo%)
  (define this (new TransformInfoHttp% [jclass "TransformInfoHttp"]))
  (TransformInfoHttp.jinit_3 this jp1 jp2 jp3)
  this)

(define (TransformInfoHttp.jinit_2 this _propertiesHashMap _pageContext)
  (TransformInfo.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abContext this (AbContext.jnew_2 _propertiesHashMap _pageContext))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties HashMap: " (JR.send _propertiesHashMap jm_toString_0)) this "Constructor(HashMap, PageContext)")))
        (JR.send this jm_set_1 _propertiesHashMap))))
(define (TransformInfoHttp.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain TransformInfo%)
  (define this (new TransformInfoHttp% [jclass "TransformInfoHttp"]))
  (TransformInfoHttp.jinit_2 this _propertiesHashMap _pageContext)
  this)

(define (TransformInfoHttp.jinit_1 this _parentViewOfThisTransformInfoInterface)
  (TransformInfo.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abContext this (AbContext.jnew_2 (JR.send _parentViewOfThisTransformInfoInterface jm_getPropertiesHashMap_0) (JR.send _parentViewOfThisTransformInfoInterface jm_getPageContext_0))))))
(define (TransformInfoHttp.jnew_1 _parentViewOfThisTransformInfoInterface)
  (JR.clinitChain TransformInfo%)
  (define this (new TransformInfoHttp% [jclass "TransformInfoHttp"]))
  (TransformInfoHttp.jinit_1 this _parentViewOfThisTransformInfoInterface)
  this)



