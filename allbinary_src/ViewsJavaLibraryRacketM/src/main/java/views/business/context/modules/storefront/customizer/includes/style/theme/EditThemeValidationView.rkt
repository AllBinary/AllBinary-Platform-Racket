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
;; package views.business.context.modules.storefront.customizer.includes.style.theme

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt"
  "./ThemeCustomizerView.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/business/category/store/theme/StoreThemeCategoryFactory.rkt" (StoreThemeCategoryFactory.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/business/category/store/theme/StoreThemeCategoryPathValidationView.rkt" (StoreThemeCategoryPathValidationView.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/category/CategoryLoaderFactory.rkt" (CategoryLoaderFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ThemeCustomizerView.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define EditThemeValidationView%
  (class ThemeCustomizerView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.includes.style.theme.EditThemeValidationView")
    (define/public (jm_isValid_0)
    (let ([_isValid JR.null][_categoryFactoryInterface JR.null][_categoryLoaderInterface JR.null][_rootStoreThemeCategoryInterface JR.null][_storeThemeCategoryInterface JR.null][_domNodeInterface JR.null][_document JR.null][_documentString JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _isValid #t)
            (set! _categoryFactoryInterface (StoreThemeCategoryFactory.jnew_1 (JR.send this jm_getTransformInfoInterface_0)))
            (set! _categoryLoaderInterface (CategoryLoaderFactory.jm_getInstance_1 _categoryFactoryInterface))
            (set! _rootStoreThemeCategoryInterface (JR.send _categoryFactoryInterface jm_getRootInstance_0))
            (set! _storeThemeCategoryInterface (JR.send _categoryLoaderInterface jm_getAll_1 _rootStoreThemeCategoryInterface))
            (JR.set-field! f_validationInterface this (StoreThemeCategoryPathValidationView.jnew_1 _storeThemeCategoryInterface))
            (set! _isValid (JR.send (JR.get-field f_validationInterface this) jm_isValid_0))
            (set! _domNodeInterface (JR.get-field f_validationInterface this))
            (set! _document (DomDocumentHelper.jm_create_0))
            (JR.send _document jm_appendChild_1 (JR.send _domNodeInterface jm_toXmlNode_1 _document))
            (set! _documentString (XmlDocumentHelper.jm_toString_1 _document))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Setting Data: " _documentString) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
            (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_setData_1 _documentString)
            (jreturn _isValid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Getting Validation Info")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_validationInterface this) jm_validationInfo_0))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (EditThemeValidationView.jclassValue) EditThemeValidationView%)
(JR.registerType "EditThemeValidationView" EditThemeValidationView%)

(JR.registerClass! EditThemeValidationView% ThemeCustomizerView% #f)

(define (EditThemeValidationView.jinit_1 this _transformInfoInterface)
  (ThemeCustomizerView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (EditThemeValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ThemeCustomizerView%)
  (define this (new EditThemeValidationView% [jclass "EditThemeValidationView"]))
  (EditThemeValidationView.jinit_1 this _transformInfoInterface)
  this)



