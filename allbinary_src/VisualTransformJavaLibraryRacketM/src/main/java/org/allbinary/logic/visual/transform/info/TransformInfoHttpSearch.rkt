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
  "./TransformInfoHttp.rkt")
(lazy-require ["../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoHttp.rkt"))

(define TransformInfoHttpSearch%
  (class TransformInfoHttp%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch")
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
        (jreturn (AbPath.jnew_2 (JR.send this jm_getPath_0) (JR.send this jm_getDataFile_0))))))))
(define (TransformInfoHttpSearch.jclassValue) TransformInfoHttpSearch%)
(JR.registerType "TransformInfoHttpSearch" TransformInfoHttpSearch%)

(JR.registerClass! TransformInfoHttpSearch% TransformInfoHttp% #f)

(define (TransformInfoHttpSearch.jinit_1 this _searchRequest)
  (TransformInfoHttp.jinit_2 this (JR.send _searchRequest jm_getPropertiesHashMap_0) (JR.send _searchRequest jm_getPageContext_0))
    (let ([_dataFileName JR.null])
      (let/ec jreturn
        (void)
        (if (not (JR.null? (JR.send (JR.send _searchRequest jm_getStoreFront_0) jm_getName_0)))
            (begin
            (JR.send this jm_setStoreName_1 (JR.send (JR.send _searchRequest jm_getStoreFront_0) jm_getName_0)))
            (begin
            (JR.send this jm_setStoreName_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
        (set! _dataFileName (JR.send _searchRequest jm_getXslFile_0))
        (JR.send this jm_setTemplateFile_1 _dataFileName))))
(define (TransformInfoHttpSearch.jnew_1 _searchRequest)
  (JR.clinitChain TransformInfoHttp%)
  (define this (new TransformInfoHttpSearch% [jclass "TransformInfoHttpSearch"]))
  (TransformInfoHttpSearch.jinit_1 this _searchRequest)
  this)



