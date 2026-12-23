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
;; package workflows.template.data

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt"
  "../../../org/allbinary/logic/control/workflow/WorkFlowInterface.rkt"
  "../../../java/lang/Integer.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/control/workflow/WorkFlowData.rkt" (WorkFlowData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/TransformFactory.rkt" (TransformFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/logic/control/workflow/WorkFlowInterface.rkt"))

(define BasicWorkFlow%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "workflows.template.data.BasicWorkFlow")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_validationDomNodeInterface JR.null])
    (field [f_propertiesHashMap JR.null])
    (field [f_pageContext JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_get_1 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0)))))))
    (define/public (jm_getPropertiesHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_propertiesHashMap this)))))
    (define/public (jm_getPageContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pageContext this)))))
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_WORKFLOW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
        (if (JR.valueCall (JR.send (JR.get-field f_validationDomNodeInterface this) jm_isValid_0) 'jm_booleanValue_0)
            (begin
            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send (JR.get-field f_validationDomNodeInterface this) jm_view_0))
            (jreturn (Integer.jm_valueOf_1 (TagSupport.jstatic_EVAL_BODY_INCLUDE))))
            (begin
            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send (JR.get-field f_validationDomNodeInterface this) jm_validationInfo_0))
            (jreturn (Integer.jm_valueOf_1 (TagSupport.jstatic_SKIP_BODY))))))))))
(define (BasicWorkFlow.jclassValue) BasicWorkFlow%)
(JR.registerType "BasicWorkFlow" BasicWorkFlow%)

(define (BasicWorkFlow.jinit_2 this _propertiesHashMap _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_WORKFLOW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties: " (JR.send _propertiesHashMap jm_toString_0)) this "BasicWorkFlow()")))
        (JR.set-field! f_propertiesHashMap this _propertiesHashMap)
        (JR.set-field! f_pageContext this _pageContext)
        (JR.set-field! f_validationDomNodeInterface this (JR.send (TransformFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) _propertiesHashMap _pageContext)))))
(define (BasicWorkFlow.jnew_2 _propertiesHashMap _pageContext)
  (define this (new BasicWorkFlow% [jclass "BasicWorkFlow"]))
  (BasicWorkFlow.jinit_2 this _propertiesHashMap _pageContext)
  this)



