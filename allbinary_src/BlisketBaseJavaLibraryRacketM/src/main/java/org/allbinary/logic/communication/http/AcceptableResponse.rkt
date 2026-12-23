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
;; package org.allbinary.logic.communication.http

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./AcceptableResponseUtil.rkt" (AcceptableResponseUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define AcceptableResponse%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.AcceptableResponse")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])))
(define (AcceptableResponse.jclassValue) AcceptableResponse%)
(JR.registerType "AcceptableResponse" AcceptableResponse%)

(define (AcceptableResponse.jinit_3 this _candidate _tagName _index)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ([_acceptableResponseUtil JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 _tagName this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _acceptableResponseUtil (AcceptableResponseUtil.jm_getInstance_0))
        (JR.send (JR.get-field f_candidateVector _acceptableResponseUtil) jm_addAt_2 _index _candidate)
        (JR.send (JR.get-field f_tagNameVector _acceptableResponseUtil) jm_addAt_2 _index _tagName))))
(define (AcceptableResponse.jnew_3 _candidate _tagName _index)
  (define this (new AcceptableResponse% [jclass "AcceptableResponse"]))
  (AcceptableResponse.jinit_3 this _candidate _tagName _index)
  this)



