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
;; package org.allbinary.logic.visual.theme

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"
  "../../../../../org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface.rkt"
  "../../../../../java/lang/Boolean.rkt"
  "./ThemeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/category/store/theme/StoreThemeCategoryFactory.rkt" (StoreThemeCategoryFactory.jnew_1)])
(lazy-require ["../../../../../org/allbinary/data/tree/category/CategoryLoaderFactory.rkt" (CategoryLoaderFactory.jm_getInstance_1)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomData.rkt" (DomData.jstatic_VALUE)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/sql/AbSqlData.rkt" (AbSqlData.jstatic_MINSTRING AbSqlData.jstatic_MAXSTRING)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/PathUtil.rkt" (PathUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/template/customizer/includes/style/css/template/retail/CssStyleValidation.rkt" (CssStyleValidation.jnew_1)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./ThemeData.rkt" (ThemeData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ThemeInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface.rkt"))

(define ThemeValidation%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.theme.ThemeValidation")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_transformInfoInterface JR.null])
    (field [f_styleValidationInterface JR.null])
    (field [f_themeName JR.null])
    (field [f_themePreviewImageName JR.null])
    (field [f_webAppAbPath JR.null])
    (field [f_categoryAbPath JR.null])
    (field [f_fileAbPath JR.null])
    (define/public (jm_init_0)
    (let ([_categoryFactoryInterface JR.null][_categoryLoaderInterface JR.null][_rootStoreThemeCategoryInterface JR.null])
      (let/ec jreturn
        (set! _categoryFactoryInterface (StoreThemeCategoryFactory.jnew_1 (JR.send this jm_getTransformInfoInterface_0)))
        (set! _categoryLoaderInterface (CategoryLoaderFactory.jm_getInstance_1 _categoryFactoryInterface))
        (set! _rootStoreThemeCategoryInterface (JR.send _categoryFactoryInterface jm_getRootInstance_0))
        (JR.send this jm_init_1 _rootStoreThemeCategoryInterface))))
    (define/public (jm_init_1 _storeThemeCategoryInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileAbPath this (AbPath.jnew_2 (JR.concat (JR.toString (JR.send _storeThemeCategoryInterface jm_getRootFilePath_0)) (JR.send (JR.get-field f_categoryAbPath this) jm_toString_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.set-field! f_webAppAbPath this (JR.send _storeThemeCategoryInterface jm_getWebAppPath_0)))))
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformInfoInterface this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_themeName this)))))
    (define/public (jm_getPreviewImageName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_themePreviewImageName this)))))
    (define/public (jm_getPreviewImagePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (JR.send (JR.get-field f_webAppAbPath this) jm_toString_0) (JR.send (JR.get-field f_categoryAbPath this) jm_toString_0))))))
    (define/public (jm_getPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_categoryAbPath this) jm_toString_0)))))
    (define/public (jm_getCssStyleValidation_0)
    (let ([_cssStyleFileAbPath JR.null][_cryptFileReader JR.null][_document JR.null])
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_styleValidationInterface this))
            (begin
            (set! _cssStyleFileAbPath (AbPath.jnew_2 (JR.send (JR.get-field f_fileAbPath this) jm_toString_0) (JR.concat (JR.concat (JR.get-field f_themeName this) (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0))) (JR.get-field f_UNCRYPTED_EXTENSION (CategoryData.jm_getInstance_0)))))
            (set! _cryptFileReader (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (CategoryData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (CategoryData.jm_getInstance_0))))
            (set! _document (DomDocumentHelper.jm_create_1 (JR.send _cryptFileReader jm_get_1 _cssStyleFileAbPath)))
            (JR.set-field! f_styleValidationInterface this (CssStyleValidation.jnew_1 _document))))
        (jreturn (JR.get-field f_styleValidationInterface this)))))
    (define/public (jm_isValid_0)
    (let ([_isValid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _isValid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 (JR.send (JR.get-field f_categoryAbPath this) jm_toString_0) (AbSqlData.jstatic_MINSTRING) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (set! _isValid #f)))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 (JR.get-field f_themeName this) (AbSqlData.jstatic_MINSTRING) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (set! _isValid #f)))
            (when (not (JR.valueCall (JR.send (JR.send this jm_getCssStyleValidation_0) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (set! _isValid #f)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "End: " (JR.str _isValid)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn _isValid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Theme Validation Error")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getName_0)))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getName_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getPath_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getPreviewImageName_0))
        (JR.send _vector jm_add_1 (JR.send this jm_getPreviewImagePath_0))
        (jreturn _vector))))
    (define/public (jm_toHashMap_0)
    (let ([_themeData JR.null][_hashMap JR.null])
      (let/ec jreturn
        (set! _themeData (ThemeData.jm_getInstance_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NAME _themeData) (JR.send this jm_getName_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PATH _themeData) (JR.send this jm_getPath_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PREVIEW_IMAGE_NAME _themeData) (JR.send this jm_getPreviewImageName_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PREVIEW_IMAGE_PATH _themeData) (JR.send this jm_getPreviewImagePath_0))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_domNodeInterface JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (ThemeData.jm_getInstance_0)) (JR.send this jm_toHashMap_0)))
        (set! _domNodeInterface (JR.send this jm_getCssStyleValidation_0))
        (JR.send _node jm_appendChild_1 (JR.send _domNodeInterface jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (ThemeValidation.jclassValue) ThemeValidation%)
(JR.registerType "ThemeValidation" ThemeValidation%)

(define (ThemeValidation.jinit_3 this _transformInfoInterface _cssStyleValidation _categoryThemePath)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ([_pathData JR.null][_pathUtil JR.null])
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (set! _pathData (AbPathData.jm_getInstance_0))
        (set! _pathUtil (PathUtil.jm_getInstance_0))
        (JR.set-field! f_categoryAbPath this (JR.send _pathUtil jm_removeNameFromPath_1 _categoryThemePath))
        (JR.set-field! f_themeName this (JR.send _pathData jm_getNameFromPath_1 _categoryThemePath))
        (JR.set-field! f_styleValidationInterface this _cssStyleValidation)
        (JR.send this jm_init_0))))
(define (ThemeValidation.jnew_3 _transformInfoInterface _cssStyleValidation _categoryThemePath)
  (define this (new ThemeValidation% [jclass "ThemeValidation"]))
  (ThemeValidation.jinit_3 this _transformInfoInterface _cssStyleValidation _categoryThemePath)
  this)

(define (ThemeValidation.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "TransformInfoInterface") (JR.namedInstance? jp2 "HashMap"))
         ((lambda (_transformInfoInterface _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ([_categoryThemeAbPath JR.null][_pathData JR.null][_pathUtil JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface)
        (set! _categoryThemeAbPath (AbPath.jnew_2 (JR.send _hashMap jm_get_1 (JR.get-field f_PATH (ThemeData.jm_getInstance_0))) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _pathData (AbPathData.jm_getInstance_0))
        (set! _pathUtil (PathUtil.jm_getInstance_0))
        (JR.set-field! f_categoryAbPath this (JR.send _pathUtil jm_removeNameFromPath_1 (JR.send _categoryThemeAbPath jm_toString_0)))
        (JR.set-field! f_themeName this (JR.send _pathData jm_getNameFromPath_1 (JR.send _categoryThemeAbPath jm_toString_0)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "CategoryThemePath: ")
            (JR.send _stringBuffer jm_append_1 (JR.send _categoryThemeAbPath jm_toString_0))
            (JR.send _stringBuffer jm_append_1 " & CategoryPath: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_categoryAbPath this) jm_toString_0))
            (JR.send _stringBuffer jm_append_1 " & ThemeName: ")
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_themeName this))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Http Request Constructor" this (JR.send _stringBuffer jm_toString_0))))
        (JR.send this jm_init_0)))) jp1 jp2)]
        [else
         ((lambda (_storeThemeCategoryInterface _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ([_themeNameNode JR.null][_valueNode JR.null][_previewImageNameNode JR.null][_previewImageNameValueNode JR.null])
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this (JR.send _storeThemeCategoryInterface jm_getTransformInfoInterface_0))
        (JR.set-field! f_categoryAbPath this (JR.send _storeThemeCategoryInterface jm_getPath_0))
        (set! _themeNameNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (ThemeData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (set! _valueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (JR.send _themeNameNode jm_getChildNodes_0)))
        (JR.set-field! f_themeName this (DomNodeHelper.jm_getTextNodeValue_1 _valueNode))
        (set! _previewImageNameNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_PREVIEW_IMAGE_NAME (ThemeData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (set! _previewImageNameValueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (JR.send _previewImageNameNode jm_getChildNodes_0)))
        (JR.set-field! f_themePreviewImageName this (DomNodeHelper.jm_getTextNodeValue_1 _previewImageNameValueNode))
        (JR.set-field! f_webAppAbPath this (JR.send _storeThemeCategoryInterface jm_getWebAppPath_0))
        (JR.send this jm_init_1 _storeThemeCategoryInterface)))) jp1 jp2)]))

(define (ThemeValidation.jnew_2 jp1 jp2)
  (define this (new ThemeValidation% [jclass "ThemeValidation"]))
  (ThemeValidation.jinit_2 this jp1 jp2)
  this)



