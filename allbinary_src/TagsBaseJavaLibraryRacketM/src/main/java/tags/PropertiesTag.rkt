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
;; package tags

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/util/HashMap.rkt"
  "./CommandTag.rkt")
(lazy-require ["../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./CommandTag.rkt"))

(define PropertiesTag%
  (class CommandTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.PropertiesTag")
    (field [f_logUtil JR.null])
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
        (jreturn (CommandTag.jstatic_EVAL_PAGE)))))))
(define (PropertiesTag.jclassValue) PropertiesTag%)
(JR.registerType "PropertiesTag" PropertiesTag%)

(JR.registerClass! PropertiesTag% CommandTag% #f)

(define (PropertiesTag.jinit_0 this)
  (CommandTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.set-field! f_propertiesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))))
(define (PropertiesTag.jnew_0)
  (JR.clinitChain CommandTag%)
  (define this (new PropertiesTag% [jclass "PropertiesTag"]))
  (PropertiesTag.jinit_0 this)
  this)



