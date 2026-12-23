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
;; package views.business.context.modules.storefront.customizer.template

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"
  "../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.rkt" (TransformInfoEntityBuilder.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/TransformFactory.rkt" (TransformFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/GeneratorTransformInfoData.rkt" (GeneratorTransformInfoData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfosData.rkt" (TransformInfosData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../views/business/context/modules/storefront/customizer/template/objectConfig/InsertTemplateCustomizerTransformInfoObjectConfig.rkt" (InsertTemplateCustomizerTransformInfoObjectConfig.jnew_2)])
(lazy-require ["../../../../../../../views/business/context/modules/storefront/customizer/template/objectConfig/NoTemplateTransformInfoObjectConfig.rkt" (NoTemplateTransformInfoObjectConfig.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../../../views/ValidationOnlyTempUtil.rkt" (ValidationOnlyTempUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

;Sets Template Type
(define InsertCustomizerValidationView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView")
    (field [f_viewName JR.null])
    (define/public (jm_isValid_0)
    (let ([_isValid JR.null][_objectConfig JR.null][_componentVector JR.null][_size JR.null][_stringBuffer JR.null][_transformInfo JR.null][_transformInfoName JR.null][_componentInterface JR.null][_templateViewObjectConfig JR.null][_storeName JR.null][_endIndex JR.null][_storePrepend JR.null][_viewNamePostfix JR.null][_newViewNameStringBuffer JR.null][_commonSeps JR.null][_transformInfosData JR.null][_newViewName JR.null][_updatedTransformInfoHashMap JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Started Validation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (set! _isValid #t)
            (if (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_viewName this))
                (begin
                (set! _isValid #f))
                (begin
                (set! _objectConfig (NoTemplateTransformInfoObjectConfig.jnew_2 (JR.send this jm_getTransformInfoInterface_0) (JR.send (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getObjectConfigInterface_0) jm_toXmlDoc_0)))
                (set! _componentVector (JR.send _objectConfig jm_getGroupTransforms_0))
                (set! _size (JR.send _componentVector jm_size_0))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "Pointing ")
                    (JR.send _stringBuffer jm_appendint_1 (JR.send _componentVector jm_size_0))
                    (JR.send _stringBuffer jm_append_1 " Components")
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _transformInfo (JR.send _componentVector jm_get_1 _index))
                    (set! _transformInfoName (JR.send _transformInfo jm_getName_0))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Setting Template Component with ViewName: " _transformInfoName) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                    (set! _componentInterface (JR.send (TransformFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) _transformInfoName (JR.send this jm_getTransformInfoInterface_0)))
                    (set! _templateViewObjectConfig (InsertTemplateCustomizerTransformInfoObjectConfig.jnew_2 (JR.send _componentInterface jm_getTransformInfoInterface_0) (JR.send (JR.send (JR.send _componentInterface jm_getTransformInfoInterface_0) jm_getObjectConfigInterface_0) jm_toXmlDoc_0)))
                    (set! _storeName (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0))
                    (set! _endIndex (JR.i32 (+ (JR.indexOf (JR.get-field f_viewName this) _storeName) (string-length _storeName))))
                    (set! _storePrepend (JR.substring (JR.get-field f_viewName this) 0 _endIndex))
                    (set! _viewNamePostfix (JR.substring (JR.get-field f_viewName this) _endIndex (string-length (JR.get-field f_viewName this))))
                    (set! _newViewNameStringBuffer (StringMaker.jnew_0))
                    (JR.send _newViewNameStringBuffer jm_append_1 _storePrepend)
                    (set! _commonSeps (CommonSeps.jm_getInstance_0))
                    (set! _transformInfosData (TransformInfosData.jm_getInstance_0))
                    (if (>= (JR.indexOf _transformInfoName (JR.get-field f_SMALL_PREVIEW _transformInfosData)) 0)
                        (begin
                        (JR.send _newViewNameStringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
                        (JR.send _newViewNameStringBuffer jm_append_1 (JR.get-field f_SMALL_PREVIEW _transformInfosData)))
                        (when (>= (JR.indexOf _transformInfoName (JR.get-field f_PREVIEW _transformInfosData)) 0)
                        (begin
                        (JR.send _newViewNameStringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
                        (JR.send _newViewNameStringBuffer jm_append_1 (JR.get-field f_PREVIEW _transformInfosData)))))
                    (JR.send _newViewNameStringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
                    (JR.send _newViewNameStringBuffer jm_append_1 _viewNamePostfix)
                    (when (>= (JR.indexOf _transformInfoName (GeneratorTransformInfoData.jstatic_NAME)) 0)
                        (begin
                        (JR.send _newViewNameStringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
                        (JR.send _newViewNameStringBuffer jm_append_1 (GeneratorTransformInfoData.jstatic_NAME))))
                    (set! _newViewName (JR.send _newViewNameStringBuffer jm_toString_0))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 "Template Component: ")
                        (JR.send _stringBuffer jm_append_1 _transformInfoName)
                        (JR.send _stringBuffer jm_append_1 "\n Now Pointing To View Name: ")
                        (JR.send _stringBuffer jm_append_1 _newViewName)
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                    (JR.send _templateViewObjectConfig jm_set_1 _newViewName)
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 "Template Component: ")
                        (JR.send _stringBuffer jm_append_1 _transformInfoName)
                        (JR.send _stringBuffer jm_append_1 "\n with ObjectConfig: ")
                        (JR.send _stringBuffer jm_append_1 (JR.send _templateViewObjectConfig jm_toString_0))
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                    (JR.send (JR.send _componentInterface jm_getTransformInfoInterface_0) jm_setObjectConfigInterface_1 _templateViewObjectConfig)
                    (set! _updatedTransformInfoHashMap (JR.send (JR.send _componentInterface jm_getTransformInfoInterface_0) jm_toHashMap_0))
                    (JR.send (TransformInfoEntityBuilder.jm_getInstance_0) jm_update_1 _updatedTransformInfoHashMap))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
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
            (JR.send _stringBuffer jm_append_1 "Error: Template Name Is Empty.")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (ValidationOnlyTempUtil.jm_getInstance_0) jm_view_1 this)))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (InsertCustomizerValidationView.jclassValue) InsertCustomizerValidationView%)
(JR.registerType "InsertCustomizerValidationView" InsertCustomizerValidationView%)

(JR.registerClass! InsertCustomizerValidationView% HttpStoreComponentView% #f)

(define (InsertCustomizerValidationView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_requestHashMap JR.null])
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (set! _requestHashMap (JR.send (RequestParams.jnew_1 (JR.send this jm_getPageContext_0)) jm_toHashMap_0))
        (JR.set-field! f_viewName this (JR.send _requestHashMap jm_get_1 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)))))))
(define (InsertCustomizerValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new InsertCustomizerValidationView% [jclass "InsertCustomizerValidationView"]))
  (InsertCustomizerValidationView.jinit_1 this _transformInfoInterface)
  this)



