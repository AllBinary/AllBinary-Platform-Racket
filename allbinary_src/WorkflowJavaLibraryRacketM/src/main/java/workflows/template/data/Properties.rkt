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
  "../../../java/util/HashMap.rkt")
(lazy-require ["../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define Properties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "workflows.template.data.Properties")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_propertiesHashMap JR.null])
    (define/public (jm_getPropertiesHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_propertiesHashMap this)))))
    (define/public (jm_doEndTag_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Tag Ended" this "doEndTag")))
        (JR.set-field! f_propertiesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (jreturn (TagSupport.jstatic_EVAL_PAGE)))))))
(define (Properties.jclassValue) Properties%)
(JR.registerType "Properties" Properties%)

(define (Properties.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Start/Tag" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.set-field! f_propertiesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))))
(define (Properties.jnew_0)
  (define this (new Properties% [jclass "Properties"]))
  (Properties.jinit_0 this)
  this)



