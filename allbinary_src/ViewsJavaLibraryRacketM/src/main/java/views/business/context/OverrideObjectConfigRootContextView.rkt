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
;; package views.business.context

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/TransformFactory.rkt" (TransformFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/GeneratorTransformInfoData.rkt" (GeneratorTransformInfoData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/RootTransformInfoData.rkt" (RootTransformInfoData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/TransformInfoHttp.rkt" (TransformInfoHttp.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactory.rkt" (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))

(define OverrideObjectConfigRootContextView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.OverrideObjectConfigRootContextView")
    (define/override (jm_view_0)
    (let ([_rootTransformInfoInterface JR.null][_stringBuffer JR.null][_nameStart JR.null][_overrideObjectConfigDocument JR.null][_transformFactory JR.null][_rootComponentInterface JR.null][_transformTemplateInterface JR.null][_componentInterface JR.null][_transformInfoObjectConfigInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0)) this "view()")))
            (set! _rootTransformInfoInterface (TransformInfoHttp.jnew_1 (JR.send this jm_getTransformInfoInterface_0)))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
            (set! _nameStart (JR.send _stringBuffer jm_toString_0))
            (if (> (JR.send (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0) jm_indexOf_1 (GeneratorTransformInfoData.jstatic_NAME)) 0)
                (begin
                (JR.send _rootTransformInfoInterface jm_setName_1 (JR.concat _nameStart (GeneratorTransformInfoData.jstatic_NAME))))
                (if (> (JR.send (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0) jm_indexOf_1 (RootTransformInfoData.jstatic_NAME)) 0)
                (begin
                (JR.send _rootTransformInfoInterface jm_setName_1 (JR.concat _nameStart (RootTransformInfoData.jstatic_NAME))))
                (begin
                (raise (JR.newException "Exception" "Override Currently Not Supported")))))
            (set! _overrideObjectConfigDocument (JR.send (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getObjectConfigInterface_0) jm_toXmlDoc_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Retrieved OverrideObjectConfig: " (XmlDocumentHelper.jm_toString_1 _overrideObjectConfigDocument)) this "view()")))
            (set! _transformFactory (TransformFactory.jm_getInstance_0))
            (set! _rootComponentInterface (JR.send _transformFactory jm_getInstance_3 (JR.get-field f_abeClientInformation this) (JR.send _rootTransformInfoInterface jm_getName_0) _rootTransformInfoInterface))
            (set! _transformTemplateInterface _rootComponentInterface)
            (set! _componentInterface (JR.send _transformFactory jm_getInstance_3 (JR.get-field f_abeClientInformation this) (JR.send _transformTemplateInterface jm_getName_0) (JR.send _rootComponentInterface jm_getTransformInfoInterface_0)))
            (set! _transformInfoObjectConfigInterface (JR.send (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) (JR.send _componentInterface jm_getTransformInfoInterface_0) _overrideObjectConfigDocument))
            (JR.send (JR.send _componentInterface jm_getTransformInfoInterface_0) jm_setObjectConfigInterface_1 _transformInfoObjectConfigInterface)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Set OverrideObjectConfig: " (JR.toString (JR.send (JR.send _componentInterface jm_getTransformInfoInterface_0) jm_getObjectConfigInterface_0))) this "view()")))
            (jreturn (JR.send _componentInterface jm_view_0))))))))
(define (OverrideObjectConfigRootContextView.jclassValue) OverrideObjectConfigRootContextView%)
(JR.registerType "OverrideObjectConfigRootContextView" OverrideObjectConfigRootContextView%)

(JR.registerClass! OverrideObjectConfigRootContextView% HttpStoreComponentView% #f)

(define (OverrideObjectConfigRootContextView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this "OverrideObjectRootContextView()"))))))
(define (OverrideObjectConfigRootContextView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new OverrideObjectConfigRootContextView% [jclass "OverrideObjectConfigRootContextView"]))
  (OverrideObjectConfigRootContextView.jinit_1 this _transformInfoInterface)
  this)



