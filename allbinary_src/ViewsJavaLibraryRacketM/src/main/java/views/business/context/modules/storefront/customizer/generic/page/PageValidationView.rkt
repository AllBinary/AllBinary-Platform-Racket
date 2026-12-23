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
;; package views.business.context.modules.storefront.customizer.generic.page

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../../../../../java/lang/Boolean.rkt"
  "./PageView.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.rkt" (TransformInfoEntityBuilder.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/page/PageValidation.rkt" (PageValidation.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.rkt" (TitleData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../views/business/context/modules/storefront/customizer/CustomizerUtil.rkt" (CustomizerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./PageView.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define PageValidationView%
  (class PageView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.generic.page.PageValidationView")
    (define/public (jm_isValid_0)
    (let ([_isValid JR.null][_transformInfoEntityInterface JR.null][_pageObjectConfigInterface JR.null][_allViewsToBeModifiedVector JR.null][_size JR.null][_transformInfoInterface JR.null][_viewNameOfViewToBeModified JR.null][_stringBuffer JR.null][_httpTransformInfoInterface JR.null][_specifiedTransformInfoInterface JR.null][_hashMap JR.null][_title JR.null][_pageValidation JR.null][_document JR.null][_documentString JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _isValid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (set! _transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
            (set! _pageObjectConfigInterface (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getObjectConfigInterface_0))
            (set! _allViewsToBeModifiedVector (JR.send _pageObjectConfigInterface jm_getGroupTransforms_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Views To Be Modified: " (JR.str (JR.send _allViewsToBeModifiedVector jm_size_0))) this "get(transformInfoInterface)")))
            (set! _size (JR.send _allViewsToBeModifiedVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _transformInfoInterface (JR.send _allViewsToBeModifiedVector jm_get_1 _index))
                (set! _viewNameOfViewToBeModified (JR.send _transformInfoInterface jm_getName_0))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0))
                    (JR.send _stringBuffer jm_append_1 " is modifying view: ")
                    (JR.send _stringBuffer jm_append_1 _viewNameOfViewToBeModified)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "insert()")))
                (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
                (set! _specifiedTransformInfoInterface (JR.send _transformInfoEntityInterface jm_get_3 _viewNameOfViewToBeModified (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) (JR.send _httpTransformInfoInterface jm_getPageContext_0)))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0))
                    (JR.send _stringBuffer jm_append_1 " is adding data to view: ")
                    (JR.send _stringBuffer jm_append_1 _viewNameOfViewToBeModified)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "insert()")))
                (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
                (set! _title (JR.send (JR.send _specifiedTransformInfoInterface jm_getName_0) jm_substring_1 (JR.valueCall (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0) 'jm_length_0)))
                (if (eq? (JR.compareTo _title "index") 0)
                    (begin
                    (JR.send _hashMap jm_put_2 (JR.get-field f_TEXT (TitleData.jm_getInstance_0)) (JR.concat (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0) " - Home Page")))
                    (begin
                    (JR.send _hashMap jm_put_2 (JR.get-field f_TEXT (TitleData.jm_getInstance_0)) (JR.concat (JR.concat (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0) " -") _title))))
                (set! _pageValidation (PageValidation.jnew_1 _hashMap))
                (when (eq? (JR.send _pageValidation jm_isValid_0) #f)
                    (begin
                    (set! _isValid #f)))
                (when (eq? _isValid #t)
                    (begin
                    (set! _document (DomDocumentHelper.jm_create_0))
                    (JR.send _document jm_appendChild_1 (JR.send _pageValidation jm_toXmlNode_1 _document))
                    (set! _documentString (XmlDocumentHelper.jm_toString_1 _document))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 _viewNameOfViewToBeModified)
                        (JR.send _stringBuffer jm_append_1 " is changing data in ")
                        (JR.send _stringBuffer jm_append_1 (JR.toString (JR.send _specifiedTransformInfoInterface jm_getDataFilePath_0)))
                        (JR.send _stringBuffer jm_append_1 " to the following data:\n")
                        (JR.send _stringBuffer jm_append_1 _documentString)
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                    (JR.send (CustomizerUtil.jm_getInstance_0) jm_write_2 _specifiedTransformInfoInterface _documentString))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _isValid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null][_transformInfoEntityInterface JR.null][_objectConfig JR.null][_httpTransformInfoInterface JR.null][_allViewsToBeModifiedVector JR.null][_size JR.null][_transformInfoInterface JR.null][_viewNameOfViewToBeModified JR.null][_specifiedTransformInfoInterface JR.null][_hashMap JR.null][_title JR.null][_pageValidation JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "An auto generated page name was invalid.")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
            (set! _objectConfig (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getObjectConfigInterface_0))
            (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
            (set! _allViewsToBeModifiedVector (JR.send _objectConfig jm_getGroupTransforms_0))
            (set! _size (JR.send _allViewsToBeModifiedVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _transformInfoInterface (JR.send _allViewsToBeModifiedVector jm_get_1 _index))
                (set! _viewNameOfViewToBeModified (JR.send _transformInfoInterface jm_getName_0))
                (set! _specifiedTransformInfoInterface (JR.send _transformInfoEntityInterface jm_get_3 _viewNameOfViewToBeModified (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) (JR.send _httpTransformInfoInterface jm_getPageContext_0)))
                (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
                (set! _title (JR.send (JR.send _specifiedTransformInfoInterface jm_getName_0) jm_substring_1 (JR.valueCall (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0) 'jm_length_0)))
                (if (eq? (JR.compareTo _title "index") 0)
                    (begin
                    (JR.send _hashMap jm_put_2 (JR.get-field f_TEXT (TitleData.jm_getInstance_0)) (JR.concat (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0) " - Home Page")))
                    (begin
                    (JR.send _hashMap jm_put_2 (JR.get-field f_TEXT (TitleData.jm_getInstance_0)) (JR.concat (JR.concat (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0) " -") _title))))
                (set! _pageValidation (PageValidation.jnew_1 _hashMap))
                (when (eq? (JR.send _pageValidation jm_isValid_0) #f)
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.concat "TransformInfo Name for PageValidation:" (JR.send _specifiedTransformInfoInterface jm_getName_0)))
                    (JR.send _stringBuffer jm_append_1 (JR.concat "PageValidation:" (JR.str _hashMap)))
                    (JR.send _stringBuffer jm_append_1 (JR.concat "PageValidation Info:" (JR.str (JR.send _pageValidation jm_validationInfo_0)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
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
(define (PageValidationView.jclassValue) PageValidationView%)
(JR.registerType "PageValidationView" PageValidationView%)

(JR.registerClass! PageValidationView% PageView% #f)

(define (PageValidationView.jinit_1 this _transformInfoInterface)
  (PageView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this "PageViewValidation()"))))))
(define (PageValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain PageView%)
  (define this (new PageValidationView% [jclass "PageValidationView"]))
  (PageValidationView.jinit_1 this _transformInfoInterface)
  this)



