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
  "./TransformInfoHttp.rkt"
  "./TransformInfoHttpStoreInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoHttp.rkt"))
(provide (all-from-out "./TransformInfoHttpStoreInterface.rkt"))

(define TransformInfoHttpStore%
  (class TransformInfoHttp%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore")
    (define/public (jm_getPath_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getStoreName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/override (jm_getTemplateFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.send this jm_getPath_0) (JR.send this jm_getTemplateFile_0))))))
    (define/override (jm_getObjectConfigFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.send this jm_getPath_0) (JR.send this jm_getObjectConfigFile_0))))))
    (define/override (jm_getDataFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.send this jm_getPath_0) (JR.send this jm_getDataFile_0))))))
    (define/override (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn
        (super jm_setStoreName_1 _value))))
    (define/override (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getStoreName_0)))))))
(define (TransformInfoHttpStore.jclassValue) TransformInfoHttpStore%)
(JR.registerType "TransformInfoHttpStore" TransformInfoHttpStore%)

(JR.registerClass! TransformInfoHttpStore% TransformInfoHttp% #f)

(define (TransformInfoHttpStore.jinit_2 this _propertiesHashMap _pageContext)
  (TransformInfoHttp.jinit_3 this _propertiesHashMap _pageContext #t)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties HashMap: " (JR.send _propertiesHashMap jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (TransformInfoHttpStore.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain TransformInfoHttp%)
  (define this (new TransformInfoHttpStore% [jclass "TransformInfoHttpStore"]))
  (TransformInfoHttpStore.jinit_2 this _propertiesHashMap _pageContext)
  this)

(define (TransformInfoHttpStore.jinit_3 this jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap") (JR.namedInstance? jp2 "HashMap") (JR.namedInstance? jp3 "PageContext"))
         ((lambda (_databaseHashMap _propertiesHashMap _pageContext)
  (TransformInfoHttp.jinit_3 this _databaseHashMap _propertiesHashMap _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Database HashMap: ")
            (JR.send _stringBuffer jm_append_1 (JR.send _databaseHashMap jm_toString_0))
            (JR.send _stringBuffer jm_append_1 "\nProperties HashMap: ")
            (JR.send _stringBuffer jm_append_1 (JR.send _propertiesHashMap jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "Constructor(HashMap, HashMap , PageContext)")))
        (JR.send this jm_setStoreName_1 (JR.send _databaseHashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))))) jp1 jp2 jp3)]
        [else
         ((lambda (_storeFrontInterface _propertiesHashMap _pageContext)
  (TransformInfoHttp.jinit_2 this _propertiesHashMap _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties HashMap: " (JR.send _propertiesHashMap jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.send this jm_setStoreName_1 (JR.send _storeFrontInterface jm_getName_0))))) jp1 jp2 jp3)]))

(define (TransformInfoHttpStore.jnew_3 jp1 jp2 jp3)
  (JR.clinitChain TransformInfoHttp%)
  (define this (new TransformInfoHttpStore% [jclass "TransformInfoHttpStore"]))
  (TransformInfoHttpStore.jinit_3 this jp1 jp2 jp3)
  this)



