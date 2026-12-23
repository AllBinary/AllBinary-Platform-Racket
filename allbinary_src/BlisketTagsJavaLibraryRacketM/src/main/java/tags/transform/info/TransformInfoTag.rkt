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
;; package tags.transform.info

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../tags/ModifyTag.rkt")
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/OutputTypeData.rkt" (OutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../taghelpers/transform/info/TransformInfoRequestHelperFactory.rkt" (TransformInfoRequestHelperFactory.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../tags/ModifyTag.rkt"))

(define TransformInfoTag%
  (class ModifyTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.transform.info.TransformInfoTag")
    (field [f_name JR.null])
    (field [f_storeName JR.null])
    (field [f_objectFile JR.null])
    (field [f_anyType JR.null])
    (field [f_objectConfigFile JR.null])
    (field [f_objectConfig JR.null])
    (field [f_templateFile JR.null])
    (field [f_template JR.null])
    (field [f_dataFile JR.null])
    (field [f_data JR.null])
    (field [f_type JR.null])
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) (JR.get-field f_name this)))))
    (define/public (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.get-field f_storeName this)))))
    (define/public (jm_setObjectFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectFile this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_OBJECTFILENAME (TransformInfoData.jm_getInstance_0)) (JR.get-field f_objectFile this)))))
    (define/public (jm_setObject_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_anyType this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_OBJECT (TransformInfoData.jm_getInstance_0)) (JR.get-field f_anyType this)))))
    (define/public (jm_setTemplateFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_templateFile this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_TEMPLATEFILENAME (TransformInfoData.jm_getInstance_0)) (JR.get-field f_templateFile this)))))
    (define/public (jm_setTemplate_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_template this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_TEMPLATE (TransformInfoData.jm_getInstance_0)) (JR.get-field f_template this)))))
    (define/public (jm_setDataFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dataFile this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_DATAFILENAME (TransformInfoData.jm_getInstance_0)) (JR.get-field f_dataFile this)))))
    (define/public (jm_setData_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_data this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_DATA (TransformInfoData.jm_getInstance_0)) (JR.get-field f_data this)))))
    (define/public (jm_setObjectConfigFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectConfigFile this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_OBJECTCONFIGFILENAME (TransformInfoData.jm_getInstance_0)) (JR.get-field f_objectConfigFile this)))))
    (define/public (jm_setObjectConfig_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectConfig this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_OBJECTCONFIG (TransformInfoData.jm_getInstance_0)) (JR.get-field f_objectConfig this)))))
    (define/public (jm_setType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_NAME (OutputTypeData.jm_getInstance_0)) (JR.get-field f_type this))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TransformInfoTag type set: " (JR.get-field f_type this)) this "setType"))))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getObjectFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_objectFile this)))))
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (ModifyTag.jstatic_SKIP_BODY))))])
            (jreturn (super jm_doStartTag_0))))))))
(define (TransformInfoTag.jclassValue) TransformInfoTag%)
(JR.registerType "TransformInfoTag" TransformInfoTag%)

(JR.registerClass! TransformInfoTag% ModifyTag% #f)

(define (TransformInfoTag.jinit_0 this)
  (ModifyTag.jinit_1 this (TransformInfoRequestHelperFactory.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void))))
(define (TransformInfoTag.jnew_0)
  (JR.clinitChain ModifyTag%)
  (define this (new TransformInfoTag% [jclass "TransformInfoTag"]))
  (TransformInfoTag.jinit_0 this)
  this)

(define (TransformInfoTag.jinit_1 this _tagHelperFactoryInterface)
  (ModifyTag.jinit_1 this _tagHelperFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void))))
(define (TransformInfoTag.jnew_1 _tagHelperFactoryInterface)
  (JR.clinitChain ModifyTag%)
  (define this (new TransformInfoTag% [jclass "TransformInfoTag"]))
  (TransformInfoTag.jinit_1 this _tagHelperFactoryInterface)
  this)



