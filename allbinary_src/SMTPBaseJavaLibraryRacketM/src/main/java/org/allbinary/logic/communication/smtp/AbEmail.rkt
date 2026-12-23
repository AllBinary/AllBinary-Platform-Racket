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
;; package org.allbinary.logic.communication.smtp

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "./EmailInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./Email.rkt" (Email.jnew_7 Email.jnew_8)])
(provide (all-defined-out))
(provide (all-from-out "./EmailInterface.rkt"))

(define AbEmail%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.AbEmail")
    (field [f_email JR.null])
    (define/public (jm_getMimeMessage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_email this) jm_getMimeMessage_0)))))
    (define/public (jm_getDebugInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_email this) jm_getDebugInfo_0)))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_email this) jm_log_0)))))
    (define/public (jm_toHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_email this) jm_toHashMap_0)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_email this) jm_toXmlNode_1 _document)))))
    (define/public (jm_getEmail_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_email this)))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_email this) jm_toXmlDoc_0)))))))
(define (AbEmail.jclassValue) AbEmail%)
(JR.registerType "AbEmail" AbEmail%)

(define (AbEmail.jinit_7 this _server _from _to _subject _textBody _htmlAttachment _contentBase)
    
    (let ()
      (let/ec jreturn
        (if (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.set-field! f_email this (Email.jnew_8 _from _to _subject _server _textBody _htmlAttachment _contentBase #t)))
            (begin
            (JR.set-field! f_email this (Email.jnew_7 _from _to _subject _server _textBody _htmlAttachment _contentBase)))))))
(define (AbEmail.jnew_7 _server _from _to _subject _textBody _htmlAttachment _contentBase)
  (define this (new AbEmail% [jclass "AbEmail"]))
  (AbEmail.jinit_7 this _server _from _to _subject _textBody _htmlAttachment _contentBase)
  this)



