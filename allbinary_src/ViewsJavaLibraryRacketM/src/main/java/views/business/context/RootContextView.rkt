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
  "../../../org/allbinary/logic/visual/transform/template/TransformTemplateInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/TransformFactory.rkt" (TransformFactory.jm_getInstance_0)])
(lazy-require ["../../../views/business/context/modules/storefront/customizer/template/objectConfig/NoTemplateTransformInfoObjectConfig.rkt" (NoTemplateTransformInfoObjectConfig.jnew_2)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/visual/transform/template/TransformTemplateInterface.rkt"))

(define RootContextView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.RootContextView")
    (define/override (jm_view_0)
    (let ([_viewName JR.null][_componentInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0)) this "view()")))
            (set! _viewName (JR.send this jm_getName_0))
            (set! _componentInterface (JR.send (TransformFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) _viewName (JR.send this jm_getTransformInfoInterface_0)))
            (jreturn (JR.send _componentInterface jm_view_0))))))
    (define/public (jm_getName_0)
    (let ([_objectConfig JR.null][_componentsVector JR.null][_transformInfoInterface JR.null][_viewName JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getName()" _e)))
            (raise _e)))])
            (set! _objectConfig (NoTemplateTransformInfoObjectConfig.jnew_2 (JR.send this jm_getTransformInfoInterface_0) (JR.send (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getObjectConfigInterface_0) jm_toXmlDoc_0)))
            (set! _componentsVector (JR.send _objectConfig jm_getTransforms_0))
            (when (= (JR.send _componentsVector jm_size_0) 0)
                (begin
                (raise (JR.newException "Exception" "Template View Not Set - No Components"))))
            (when (> (JR.send _componentsVector jm_size_0) 1)
                (begin
                (raise (JR.newException "Exception" (JR.concat "To Many Root Template Views: " (JR.str (JR.send _componentsVector jm_size_0)))))))
            (set! _transformInfoInterface (JR.send _componentsVector jm_get_1 0))
            (set! _viewName (JR.send _transformInfoInterface jm_getName_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Root Template With View Name: " _viewName) this "getName()")))
            (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _viewName)
                (begin
                (raise (JR.newException "Exception" "Template View Not Set - No View Name"))))
            (jreturn _viewName)))))))
(define (RootContextView.jclassValue) RootContextView%)
(JR.registerType "RootContextView" RootContextView%)

(JR.registerClass! RootContextView% HttpStoreComponentView% #f)

(define (RootContextView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this "RootContextView()"))))))
(define (RootContextView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new RootContextView% [jclass "RootContextView"]))
  (RootContextView.jinit_1 this _transformInfoInterface)
  this)



