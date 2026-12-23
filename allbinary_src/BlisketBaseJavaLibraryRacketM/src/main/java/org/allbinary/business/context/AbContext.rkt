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
;; package org.allbinary.business.context

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define AbContext%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.AbContext")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_propertiesHashMap JR.null])
    (field [f_pageContext JR.null])
    (define/public (jm_getWeblisketSession_0)
    (let ()
      (let/ec jreturn
        (jreturn (WeblisketSession.jnew_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this))))))
    (define/public (jm_getPageContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pageContext this)))))
    (define/public (jm_getPropertiesHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_propertiesHashMap this)))))))
(define (AbContext.jclassValue) AbContext%)
(JR.registerType "AbContext" AbContext%)

(define (AbContext.jinit_2 this _propertiesHashMap _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties HashMap: " (JR.send _propertiesHashMap jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.set-field! f_propertiesHashMap this _propertiesHashMap)
        (JR.set-field! f_pageContext this _pageContext))))
(define (AbContext.jnew_2 _propertiesHashMap _pageContext)
  (define this (new AbContext% [jclass "AbContext"]))
  (AbContext.jinit_2 this _propertiesHashMap _pageContext)
  this)



