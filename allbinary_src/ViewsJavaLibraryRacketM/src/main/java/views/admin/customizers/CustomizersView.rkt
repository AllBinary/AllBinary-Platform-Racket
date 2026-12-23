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
;; package views.admin.customizers

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Arrays.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.rkt" (TransformInfoEntityBuilder.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_4)])
(lazy-require ["../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_EDIT)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/control/sort/StringComparator.rkt" (StringComparator.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/CustomizerTransformInfoData.rkt" (CustomizerTransformInfoData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/template/customizer/TransformTemplateCustomizerData.rkt" (TransformTemplateCustomizerData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/template/customizer/TransformTemplateCustomizersData.rkt" (TransformTemplateCustomizersData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData.rkt" (BodyData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.rkt" (TitleData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/template/util/TransformTemplateCustomizerUtil.rkt" (TransformTemplateCustomizerUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define CustomizersView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.customizers.CustomizersView")
    (field [f_customizersVector JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_unsortedCustomizerViewVector JR.null][_size JR.null][_viewName JR.null][_index JR.null][_objectArray JR.null][_viewNameNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (jreturn JR.null)))])
            (set! _node (JR.send _document jm_createElement_1 (TransformTemplateCustomizersData.jstatic_NAME)))
            (set! _unsortedCustomizerViewVector (BasicArrayListD.jnew_0))
            (set! _size (JR.send (JR.get-field f_customizersVector this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _viewName (JR.send (JR.get-field f_customizersVector this) jm_get_1 _index))
                (when (and (and (and (> (JR.indexOf _viewName (CustomizerTransformInfoData.jstatic_NAME)) 0) (> (JR.indexOf _viewName (GLOBALS2.jstatic_EDIT)) 0)) (> (JR.indexOf _viewName (JR.get-field f_VIEWNAMEKEY (BodyData.jm_getInstance_0))) 0)) (> (JR.indexOf _viewName (JR.get-field f_VIEWNAMEKEY (TitleData.jm_getInstance_0))) 0))
                    (begin
                    (JR.send _unsortedCustomizerViewVector jm_add_1 _viewName))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _objectArray (JR.send _unsortedCustomizerViewVector jm_toArray_0))
            (Arrays.jm_sort_2 _objectArray (StringComparator.jnew_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _objectArray))
                    (let/ec jcontinue
                (set! _viewName (vector-ref _objectArray _index))
                (set! _viewNameNode (ModDomHelper.jm_createNameValueNodes_4 _document (TransformTemplateCustomizerData.jstatic_NAME) _viewName (JR.send (TransformTemplateCustomizerUtil.jm_getInstance_0) jm_getPageNameHack_2 _viewName (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0))))
                (JR.send _node jm_appendChild_1 _viewNameNode))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _node)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (CustomizersView.jclassValue) CustomizersView%)
(JR.registerType "CustomizersView" CustomizersView%)

(JR.registerClass! CustomizersView% HttpStoreComponentView% #f)

(define (CustomizersView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_customizersVector this (JR.send (TransformInfoEntityBuilder.jm_getInstance_0) jm_getNames_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0))))))
(define (CustomizersView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new CustomizersView% [jclass "CustomizersView"]))
  (CustomizersView.jinit_1 this _transformInfoInterface)
  this)



