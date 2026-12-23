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
(lazy-require ["./AbEmail.rkt" (AbEmail.jnew_7)])
(provide (all-defined-out))
(provide (all-from-out "./EmailInterface.rkt"))

(define BasicEmail%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.BasicEmail")
    (field [f_email JR.null])
    (define/public (jm_getEmail_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_email this) jm_getEmail_0)))))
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
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_email this) jm_toXmlDoc_0)))))))
(define (BasicEmail.jclassValue) BasicEmail%)
(JR.registerType "BasicEmail" BasicEmail%)

(define (BasicEmail.jinit_2 this _emailInfo _to)
    
    (let ([_basicEmailInfo JR.null])
      (let/ec jreturn
        (set! _basicEmailInfo (JR.send _emailInfo jm_getBasicEmailInfo_0))
        (JR.set-field! f_email this (AbEmail.jnew_7 (JR.send (JR.send _basicEmailInfo jm_getEmailServerConfigurationInterface_0) jm_getSmtpServer_0) (JR.send (JR.send _basicEmailInfo jm_getEmailServerConfigurationInterface_0) jm_getAccountName_0) _to (JR.send _basicEmailInfo jm_getSubject_0) (JR.send _basicEmailInfo jm_getTextBody_0) (JR.send _emailInfo jm_getHtmlAttachment_0) (JR.send _emailInfo jm_getContentBase_0))))))
(define (BasicEmail.jnew_2 _emailInfo _to)
  (define this (new BasicEmail% [jclass "BasicEmail"]))
  (BasicEmail.jinit_2 this _emailInfo _to)
  this)



