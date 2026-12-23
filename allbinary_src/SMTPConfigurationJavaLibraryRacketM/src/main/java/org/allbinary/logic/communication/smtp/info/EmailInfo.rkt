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
;; package org.allbinary.logic.communication.smtp.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define EmailInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.info.EmailInfo")
    (field [f_logUtil JR.null])
    (field [f_basicEmailInfo JR.null])
    (field [f_htmlAttachment JR.null])
    (field [f_contentBase JR.null])
    (define/public (jm_init_3 _basicEmailInfo _htmlAttachment _contentBase)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicEmailInfo this _basicEmailInfo)
        (JR.set-field! f_htmlAttachment this _htmlAttachment)
        (JR.set-field! f_contentBase this _contentBase))))
    (define/public (jm_getBasicEmailInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicEmailInfo this)))))
    (define/public (jm_getHtmlAttachment_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_htmlAttachment this)))))
    (define/public (jm_getContentBase_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_contentBase this)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat "Email Info: \n " (JR.send (JR.send this jm_getBasicEmailInfo_0) jm_toString_0))))))))
(define (EmailInfo.jclassValue) EmailInfo%)
(JR.registerType "EmailInfo" EmailInfo%)

(define (EmailInfo.jinit_1 this _basicEmailInfo)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings))))
        (JR.send this jm_init_3 _basicEmailInfo JR.null JR.null))))
(define (EmailInfo.jnew_1 _basicEmailInfo)
  (define this (new EmailInfo% [jclass "EmailInfo"]))
  (EmailInfo.jinit_1 this _basicEmailInfo)
  this)

(define (EmailInfo.jinit_3 this _basicEmailInfo _htmlAttachment _contentBase)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings))))
        (JR.send this jm_init_3 _basicEmailInfo JR.null JR.null))))
(define (EmailInfo.jnew_3 _basicEmailInfo _htmlAttachment _contentBase)
  (define this (new EmailInfo% [jclass "EmailInfo"]))
  (EmailInfo.jinit_3 this _basicEmailInfo _htmlAttachment _contentBase)
  this)



