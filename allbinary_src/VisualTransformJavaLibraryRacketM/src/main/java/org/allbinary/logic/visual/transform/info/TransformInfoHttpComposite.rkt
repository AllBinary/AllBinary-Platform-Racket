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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define TransformInfoHttpComposite%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_transformInfoInterface JR.null])
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformInfoInterface this)))))
    (define/public (jm_getWeblisketSession_0)
    (let ()
      (let/ec jreturn
        (jreturn (WeblisketSession.jnew_2 (JR.send this jm_getPropertiesHashMap_0) (JR.send this jm_getPageContext_0))))))
    (define/public (jm_getPageContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_transformInfoInterface this) jm_getPageContext_0)))))
    (define/public (jm_getPropertiesHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_transformInfoInterface this) jm_getPropertiesHashMap_0)))))))
(define (TransformInfoHttpComposite.jclassValue) TransformInfoHttpComposite%)
(JR.registerType "TransformInfoHttpComposite" TransformInfoHttpComposite%)

(define (TransformInfoHttpComposite.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface))))
(define (TransformInfoHttpComposite.jnew_1 _transformInfoInterface)
  (define this (new TransformInfoHttpComposite% [jclass "TransformInfoHttpComposite"]))
  (TransformInfoHttpComposite.jinit_1 this _transformInfoInterface)
  this)



