#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ClientInformation.rkt" (ClientInformation.jnew_4)])
(provide (all-defined-out))

(define ClientInformationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.ClientInformationFactory")
    (define/public (jm_getInstance_0)
    (let ([_logUtil JR.null][_commonStrings JR.null][_stringUtil JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 (JR.get-field f_NOT_IMPLEMENTED _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (jreturn (ClientInformation.jnew_4 (JR.get-field f_NULL_STRING _stringUtil) (JR.get-field f_NULL_STRING _stringUtil) (JR.get-field f_NULL_STRING _stringUtil) (JR.get-field f_NULL_STRING _stringUtil))))))))
(define (ClientInformationFactory.jclassValue) ClientInformationFactory%)
(JR.registerType "ClientInformationFactory" ClientInformationFactory%)

(define (ClientInformationFactory.jinit_0 this)
  (void))
(define (ClientInformationFactory.jnew_0)
  (define this (new ClientInformationFactory% [jclass "ClientInformationFactory"]))
  (ClientInformationFactory.jinit_0 this)
  this)



