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
  "../../../../../../org/allbinary/business/context/AbContext.rkt"
  "./TransformInfoHttpInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/business/context/AbContext.rkt"))
(provide (all-from-out "./TransformInfoHttpInterface.rkt"))

;Hack class should not exist
(define TransformInfoBasic%
  (class AbContext%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoBasic")
    (field [f_storeFrontInterface JR.null])
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_storeFrontInterface this) jm_getName_0)))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this))))))
    (define/public (jm_override_1 _hashMap)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getObjectFile_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getObject_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getObjectConfigInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_setObjectConfigInterface_1 _transformInfoObjectConfigInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getTemplateFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getTemplateFile_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getTemplate_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getDataFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getDataFile_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getDataDocument_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setObjectFile_1 _value)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setObject_1 _anyType)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setObjectConfigFile_1 _value)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setTemplateFile_1 _value)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setTemplate_1 _value)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setDataFile_1 _value)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setData_1 _value)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setChild_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isChild_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_getImportUriPath_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_setImportUriPath_1 _importUriPath)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toVector_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_getWeblisketSession_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getWeblisketSession_0)))))
    (define/override (jm_getPageContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getPageContext_0)))))
    (define/override (jm_getPropertiesHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getPropertiesHashMap_0)))))))
(define (TransformInfoBasic.jclassValue) TransformInfoBasic%)
(JR.registerType "TransformInfoBasic" TransformInfoBasic%)

(JR.registerClass! TransformInfoBasic% AbContext% #f)

(define (TransformInfoBasic.jinit_3 this _storeFrontInterface _propertiesHashMap _pageContext)
  (AbContext.jinit_2 this _propertiesHashMap _pageContext)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_storeFrontInterface this _storeFrontInterface))))
(define (TransformInfoBasic.jnew_3 _storeFrontInterface _propertiesHashMap _pageContext)
  (JR.clinitChain AbContext%)
  (define this (new TransformInfoBasic% [jclass "TransformInfoBasic"]))
  (TransformInfoBasic.jinit_3 this _storeFrontInterface _propertiesHashMap _pageContext)
  this)



