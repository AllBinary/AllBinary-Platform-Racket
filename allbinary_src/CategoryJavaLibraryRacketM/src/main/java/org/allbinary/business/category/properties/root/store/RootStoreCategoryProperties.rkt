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
;; package org.allbinary.business.category.properties.root.store

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/business/category/properties/CategoryPropertiesInterface.rkt"
  "../../../../../../../org/allbinary/business/category/properties/root/RootCategoryPropertiesInterface.rkt"
  "../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/category/CategoryUtil.rkt" (CategoryUtil.jm_getNameFromNode_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2 AbPath.jm_createAbPath_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/business/category/properties/root/RootCategoryPropertiesInterface.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/business/category/properties/CategoryPropertiesInterface.rkt"))

(define RootStoreCategoryProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties")
    (field [f_logUtil JR.null])
    (field [f_pathData JR.null])
    (field [f_fileAbPath JR.null])
    (field [f_abPath JR.null])
    (field [f_category JR.null])
    (field [f_isRealRoot #f])
    (field [f_webAppAbPath JR.null])
    (field [f_transformInfoInterface JR.null])
    (define/public (jm_initPath_0)
    (let ([_transformInfoHttpStoreInterface JR.null][_storeFrontInterface JR.null][_postPath JR.null][_httpServletRequest JR.null])
      (let/ec jreturn
        (set! _transformInfoHttpStoreInterface (JR.get-field f_transformInfoInterface this))
        (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send _transformInfoHttpStoreInterface jm_getStoreName_0)))
        (set! _postPath (JR.concat (JR.send _storeFrontInterface jm_getCurrentHostNamePath_0) (JR.send _storeFrontInterface jm_getCategoryPath_0)))
        (set! _httpServletRequest (JR.send (JR.send _transformInfoHttpStoreInterface jm_getPageContext_0) jm_getRequest_0))
        (JR.set-field! f_webAppAbPath this (AbPath.jnew_2 (JR.concat (JR.str (JR.send _httpServletRequest jm_getContextPath_0)) _postPath) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.send this jm_setRootFilePath_1 (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) _postPath) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_isRealRoot_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isRealRoot this)))))
    (define/public (jm_isRoot_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getValue_0)))))
    (define/public (jm_setPath_1 _path)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_abPath this _path))))
    (define/public (jm_setRootFilePath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileAbPath this _value))))
    (define/public (jm_getRootFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_fileAbPath this)))))
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_category this)))))
    (define/public (jm_getWebAppPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_webAppAbPath this)))))
    (define/public (jm_getPath_1 _categoryHierarchyInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_abPath this)))))
    (define/public (jm_getFileName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (JR.concat (JR.str (JR.send this jm_getValue_0)) (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0))) (JR.get-field f_UNCRYPTED_EXTENSION (CategoryData.jm_getInstance_0)))))))
    (define/public (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_category this _value))))
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_toHashMap_0)
    (let ([_categoryHashMap JR.null])
      (let/ec jreturn
        (set! _categoryHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _categoryHashMap jm_put_2 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)) (JR.send this jm_getValue_0))
        (jreturn _categoryHashMap))))
    (define/public (jm_toVector_0)
    (let ([_categoryVector JR.null])
      (let/ec jreturn
        (set! _categoryVector (BasicArrayListD.jnew_0))
        (JR.send _categoryVector jm_add_1 (JR.send this jm_getValue_0))
        (jreturn _categoryVector))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "filePath = ") jm_append_1 (JR.send (JR.get-field f_fileAbPath this) jm_toString_0)) jm_append_1 "\npath = ") jm_append_1 (JR.send (JR.get-field f_abPath this) jm_toString_0)) jm_append_1 "\ncategory = ") jm_append_1 (JR.get-field f_category this)) jm_toString_0) this "log()"))))))))
(define (RootStoreCategoryProperties.jclassValue) RootStoreCategoryProperties%)
(JR.registerType "RootStoreCategoryProperties" RootStoreCategoryProperties%)

(define (RootStoreCategoryProperties.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_pathData this (AbPathData.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_abPath this (AbPath.jm_createAbPath_0))
        (JR.set-field! f_category this (JR.get-field f_ROOTCATEGORY (CategoryData.jm_getInstance_0)))
        (JR.set-field! f_isRealRoot this #t)
        (JR.send this jm_initPath_0)
        (JR.send this jm_log_0))))
(define (RootStoreCategoryProperties.jnew_1 _transformInfoInterface)
  (define this (new RootStoreCategoryProperties% [jclass "RootStoreCategoryProperties"]))
  (RootStoreCategoryProperties.jinit_1 this _transformInfoInterface)
  this)

(define (RootStoreCategoryProperties.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "TransformInfoInterface") (JR.namedInstance? jp2 "AbPath"))
         ((lambda (_transformInfoInterface _categoryAbPath)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_pathData this (AbPathData.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (JR.set-field! f_abPath this _categoryAbPath)
        (JR.set-field! f_category this (JR.send (JR.get-field f_pathData this) jm_getNameFromPath_1 (JR.send _categoryAbPath jm_toString_0)))
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_category this))
            (begin
            (JR.set-field! f_isRealRoot this #t)
            (JR.set-field! f_category this (JR.get-field f_ROOTCATEGORY (CategoryData.jm_getInstance_0)))))
        (JR.send this jm_initPath_0)
        (JR.send this jm_log_0)))) jp1 jp2)]
        [(and (JR.namedInstance? jp1 "TransformInfoInterface") (JR.namedInstance? jp2 "Node"))
         ((lambda (_transformInfoInterface _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_pathData this (AbPathData.jm_getInstance_0))
    
    
    
    
    
    
    (let ([_categoryPath JR.null])
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (set! _categoryPath (CategoryUtil.jm_getNameFromNode_1 _node))
        (JR.set-field! f_abPath this (AbPath.jnew_2 _categoryPath (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.set-field! f_category this (JR.send (JR.get-field f_pathData this) jm_getNameFromPath_1 _categoryPath))
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_category this))
            (begin
            (JR.set-field! f_isRealRoot this #t)
            (JR.set-field! f_category this (JR.get-field f_ROOTCATEGORY (CategoryData.jm_getInstance_0)))))
        (JR.send this jm_initPath_0)
        (JR.send this jm_log_0)))) jp1 jp2)]
        [else
         ((lambda (_transformInfoInterface _categoryPropertiesHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_pathData this (AbPathData.jm_getInstance_0))
    
    
    
    
    
    
    (let ([_categoryPath JR.null])
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (set! _categoryPath (JR.copyString (JR.send _categoryPropertiesHashMap jm_get_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)))))
        (JR.set-field! f_abPath this (AbPath.jnew_2 _categoryPath (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.set-field! f_category this (JR.send (JR.get-field f_pathData this) jm_getNameFromPath_1 _categoryPath))
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_category this))
            (begin
            (JR.set-field! f_isRealRoot this #t)
            (JR.set-field! f_category this (JR.get-field f_ROOTCATEGORY (CategoryData.jm_getInstance_0)))))
        (JR.send this jm_initPath_0)
        (JR.send this jm_log_0)))) jp1 jp2)]))

(define (RootStoreCategoryProperties.jnew_2 jp1 jp2)
  (define this (new RootStoreCategoryProperties% [jclass "RootStoreCategoryProperties"]))
  (RootStoreCategoryProperties.jinit_2 this jp1 jp2)
  this)



