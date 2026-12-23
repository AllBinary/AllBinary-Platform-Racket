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
;; package tags.generic

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../tags/TransformTag.rkt")
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/io/InputOutputTypeData.rkt" (InputOutputTypeData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/TransformTag.rkt"))

(define GenericViewTag%
  (class TransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.generic.GenericViewTag")
    (field [f_output JR.null])
    (field [f_file JR.null])
    (define/public (jm_setOutput_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_output this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_NAME (InputOutputTypeData.jm_getInstance_0)) (JR.get-field f_output this)))))
    (define/public (jm_setFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_file this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_FILE (InputOutputTypeData.jm_getInstance_0)) (JR.get-field f_file this)))))))
(define (GenericViewTag.jclassValue) GenericViewTag%)
(JR.registerType "GenericViewTag" GenericViewTag%)

(JR.registerClass! GenericViewTag% TransformTag% #f)

(define (GenericViewTag.jinit_0 this)
  (TransformTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (GenericViewTag.jnew_0)
  (JR.clinitChain TransformTag%)
  (define this (new GenericViewTag% [jclass "GenericViewTag"]))
  (GenericViewTag.jinit_0 this)
  this)



