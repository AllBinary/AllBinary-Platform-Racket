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
;; package views.business.context.modules.storefront.customizer

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.rkt" (TransformInfoEntityBuilder.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define CustomizerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.CustomizerUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_getTransformInfoInterfaceToCustomize_2 _customizerTransformInfoInterface _transformInfoInterface)
    (let ([_transformInfoEntityInterface JR.null][_viewName JR.null][_httpTransformInfoInterface JR.null][_customizedTransformInfoInterface JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _customizerTransformInfoInterface jm_getName_0)) this "getTransformInfoInterfaceToCustomize()")))
        (set! _transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (set! _viewName (JR.send _transformInfoInterface jm_getName_0))
        (set! _httpTransformInfoInterface _customizerTransformInfoInterface)
        (set! _customizedTransformInfoInterface (JR.send _transformInfoEntityInterface jm_get_3 _viewName (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) (JR.send _httpTransformInfoInterface jm_getPageContext_0)))
        (jreturn _customizedTransformInfoInterface))))
    (define/public (jm_getTransformInfoObjectConfigComponentNodesToCustomize_2 _customizerTransformInfoInterface _transformInfoInterface)
    (let ([_transformInfoEntityInterface JR.null][_viewName JR.null][_httpTransformInfoInterface JR.null][_customizedTransformInfoInterface JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _customizerTransformInfoInterface jm_getName_0)) this "getTransformInfoObjectConfigComponentNodesToCustomize()")))
        (set! _transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (set! _viewName (JR.send _transformInfoInterface jm_getName_0))
        (set! _httpTransformInfoInterface _customizerTransformInfoInterface)
        (set! _customizedTransformInfoInterface (JR.send _transformInfoEntityInterface jm_get_3 _viewName (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) (JR.send _httpTransformInfoInterface jm_getPageContext_0)))
        (jreturn (JR.send this jm_getTransformInfoObjectConfigComponentNodes_1 _customizedTransformInfoInterface)))))
    (define/public (jm_getTransformInfoObjectConfigComponentNodes_1 _transformInfoInterface)
    (let ([_transformInfoObjectConfigInterface JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this "getTransformInfoObjectConfigComponentNodes()")))
        (set! _transformInfoObjectConfigInterface (JR.send _transformInfoInterface jm_getObjectConfigInterface_0))
        (jreturn (JR.send _transformInfoObjectConfigInterface jm_getTransforms_0)))))
    (define/public (jm_getTransformInfoObjectConfigGroupComponentNodes_1 _transformInfoInterface)
    (let ([_transformInfoObjectConfigInterface JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this "getTransformInfoObjectConfigComponentNodes()")))
        (set! _transformInfoObjectConfigInterface (JR.send _transformInfoInterface jm_getObjectConfigInterface_0))
        (jreturn (JR.send _transformInfoObjectConfigInterface jm_getGroupTransforms_0)))))
    (define/public (jm_insert_2 _transformInfoInterface _domNodeInterface)
    (let ([_transformInfoEntityInterface JR.null][_allViewsToBeModified JR.null][_document JR.null][_documentString JR.null][_stringBuffer JR.null][_size JR.null][_transformInfo JR.null][_viewNameOfViewToBeModified JR.null][_httpTransformInfoInterface JR.null][_specifiedTransformInfoInterface JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this "insert()")))
        (set! _transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (set! _allViewsToBeModified (JR.send this jm_getTransformInfoObjectConfigGroupComponentNodes_1 _transformInfoInterface))
        (set! _document (DomDocumentHelper.jm_create_0))
        (JR.send _document jm_appendChild_1 (JR.send _domNodeInterface jm_toXmlNode_1 _document))
        (set! _documentString (XmlDocumentHelper.jm_toString_1 _document))
        (set! _stringBuffer (StringMaker.jnew_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Total Views For Modification: ")
            (JR.send _stringBuffer jm_appendint_1 (JR.send _allViewsToBeModified jm_size_0))
            (JR.send _stringBuffer jm_append_1 " New Xml/Data: ")
            (JR.send _stringBuffer jm_append_1 _documentString)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "insert()")))
        (JR.send _transformInfoInterface jm_setData_1 _documentString)
        (set! _size (JR.send _allViewsToBeModified jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _transformInfo (JR.send _allViewsToBeModified jm_get_1 _index))
            (set! _viewNameOfViewToBeModified (JR.send _transformInfo jm_getName_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (JR.send _transformInfoInterface jm_getName_0))
                (JR.send _stringBuffer jm_append_1 " is modifying view: ")
                (JR.send _stringBuffer jm_append_1 _viewNameOfViewToBeModified)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "insert()")))
            (set! _httpTransformInfoInterface _transformInfoInterface)
            (set! _specifiedTransformInfoInterface (JR.send _transformInfoEntityInterface jm_get_3 _viewNameOfViewToBeModified (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) (JR.send _httpTransformInfoInterface jm_getPageContext_0)))
            (if (JR.null? _specifiedTransformInfoInterface)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 (JR.send _transformInfoInterface jm_getName_0))
                    (JR.send _stringBuffer jm_append_1 " is unable to add data to view: ")
                    (JR.send _stringBuffer jm_append_1 _viewNameOfViewToBeModified)
                    (JR.send _stringBuffer jm_append_1 " since it does not exist")
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "insert()"))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.send _transformInfoInterface jm_getName_0) " is adding data to view: ") _viewNameOfViewToBeModified) this "insert()")))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 _viewNameOfViewToBeModified)
                    (JR.send _stringBuffer jm_append_1 " is changing data in ")
                    (JR.send _stringBuffer jm_append_1 (JR.toString (JR.send _specifiedTransformInfoInterface jm_getDataFilePath_0)))
                    (JR.send _stringBuffer jm_append_1 " to the following data:\n")
                    (JR.send _stringBuffer jm_append_1 _documentString)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "insert()")))
                (JR.send this jm_write_2 _specifiedTransformInfoInterface _documentString))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_write_2 _specifiedTransformInfoInterface _documentString)
    (let ([_transformInfoEntityInterface JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _specifiedTransformInfoInterface jm_getName_0)) this "write()")))
        (set! _transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (JR.send _specifiedTransformInfoInterface jm_setData_1 _documentString)
        (JR.send _transformInfoEntityInterface jm_update_1 (JR.send _specifiedTransformInfoInterface jm_toHashMap_0)))))
    (define/public (jm_getViewDataForComponentsInObjectConfig_1 _transformInfoInterface)
    (let ([_transformInfoObjectConfigInterface JR.null][_allViewsToBeModified JR.null][_transformInfoEntityInterface JR.null][_size JR.null][_nextTransformInfoInterface JR.null][_viewNameOfViewToBeModified JR.null][_httpTransformInfoInterface JR.null][_specifiedTransformInfoInterface JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this "getViewDataForComponentsInObjectConfig()")))
        (set! _transformInfoObjectConfigInterface (JR.send _transformInfoInterface jm_getObjectConfigInterface_0))
        (set! _allViewsToBeModified (JR.send _transformInfoObjectConfigInterface jm_getGroupTransforms_0))
        (set! _transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (set! _size (JR.send _allViewsToBeModified jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextTransformInfoInterface (JR.send _allViewsToBeModified jm_get_1 _index))
            (set! _viewNameOfViewToBeModified (JR.send _nextTransformInfoInterface jm_getName_0))
            (set! _httpTransformInfoInterface _transformInfoInterface)
            (set! _specifiedTransformInfoInterface (JR.send _transformInfoEntityInterface jm_get_3 _viewNameOfViewToBeModified (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) (JR.send _httpTransformInfoInterface jm_getPageContext_0)))
            (jreturn (JR.send _specifiedTransformInfoInterface jm_getDataDocument_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (raise (JR.newException "Exception" "No Components Specified in ObjectConfig")))))))
(define (CustomizerUtil.jclassValue) CustomizerUtil%)
(JR.registerType "CustomizerUtil" CustomizerUtil%)

(define CustomizerUtil.jcell_instance 'jnone)
(define (CustomizerUtil.jstatic_instance)
  (when (eq? CustomizerUtil.jcell_instance 'jnone) (set! CustomizerUtil.jcell_instance (CustomizerUtil.jnew_0)))
  CustomizerUtil.jcell_instance)
(define (CustomizerUtil.jsetstatic_instance value) (set! CustomizerUtil.jcell_instance value))

(define (CustomizerUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (CustomizerUtil.jnew_0)
  (define this (new CustomizerUtil% [jclass "CustomizerUtil"]))
  (CustomizerUtil.jinit_0 this)
  this)

(define (CustomizerUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CustomizerUtil.jstatic_instance)))))



