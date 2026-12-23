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
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define BasicEmailInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.info.BasicEmailInfo")
    (field [f_logUtil JR.null])
    (field [f_subject JR.null])
    (field [f_textBody JR.null])
    (field [f_emailServerConfigurationInterface JR.null])
    (define/public (jm_getSubject_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_subject this)))))
    (define/public (jm_getTextBody_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_textBody this)))))
    (define/public (jm_getEmailServerConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_emailServerConfigurationInterface this)))))
    (define/public (jm_setEmailServerConfigurationInterface_1 _emailServerConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_emailServerConfigurationInterface this _emailServerConfigurationInterface))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getEmailServerConfigurationInterface_0) jm_toString_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "Subject: \n")
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getSubject_0))
        (JR.send _stringBuffer jm_append_1 "\nText Body: \n")
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTextBody_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (BasicEmailInfo.jclassValue) BasicEmailInfo%)
(JR.registerType "BasicEmailInfo" BasicEmailInfo%)

(define (BasicEmailInfo.jinit_2 this _subject _textBody)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings))))
        (JR.set-field! f_subject this _subject)
        (JR.set-field! f_textBody this _textBody))))
(define (BasicEmailInfo.jnew_2 _subject _textBody)
  (define this (new BasicEmailInfo% [jclass "BasicEmailInfo"]))
  (BasicEmailInfo.jinit_2 this _subject _textBody)
  this)



