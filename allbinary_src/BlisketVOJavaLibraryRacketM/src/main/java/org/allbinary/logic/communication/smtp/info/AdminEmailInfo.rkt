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
  "../../../../../../allbinary_java.rkt"
  "./BasicEmailInfo.rkt")
(lazy-require ["../../../../../../org/allbinary/business/user/modules/admin/configuration/AdminConfiguration.rkt" (AdminConfiguration.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./BasicEmailInfo.rkt"))

(define AdminEmailInfo%
  (class BasicEmailInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.info.AdminEmailInfo")
    (define/override (jm_init_0)
    (let ([_adminConfigurationInterface JR.null][_contextConfigurationInterface JR.null][_emailServerConfigurationInterface JR.null])
      (let/ec jreturn
        (set! _adminConfigurationInterface (AdminConfiguration.jnew_0))
        (set! _contextConfigurationInterface (JR.send _adminConfigurationInterface jm_getContextConfigurationInterface_0))
        (set! _emailServerConfigurationInterface (JR.send _contextConfigurationInterface jm_getEmailServerConfigurationInterface_0))
        (JR.send this jm_setEmailServerConfigurationInterface_1 _emailServerConfigurationInterface))))))
(define (AdminEmailInfo.jclassValue) AdminEmailInfo%)
(JR.registerType "AdminEmailInfo" AdminEmailInfo%)

(JR.registerClass! AdminEmailInfo% BasicEmailInfo% #f)

(define (AdminEmailInfo.jinit_2 this _subject _textBody)
  (BasicEmailInfo.jinit_2 this _subject _textBody)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings))))
        (JR.send this jm_init_0))))
(define (AdminEmailInfo.jnew_2 _subject _textBody)
  (JR.clinitChain BasicEmailInfo%)
  (define this (new AdminEmailInfo% [jclass "AdminEmailInfo"]))
  (AdminEmailInfo.jinit_2 this _subject _textBody)
  this)



