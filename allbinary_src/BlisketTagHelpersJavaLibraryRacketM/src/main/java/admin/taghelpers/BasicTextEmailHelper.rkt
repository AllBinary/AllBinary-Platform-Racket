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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/UserEmailEventNameData.rkt" (UserEmailEventNameData.jstatic_INSTALLER)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons.rkt" (AdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/AdminEmailInfo.rkt" (AdminEmailInfo.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/EmailInfo.rkt" (EmailInfo.jnew_1)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define BasicTextEmailHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasicTextEmailHelper")
    (field [f_abeClientInformation JR.null])
    (field [f_hashMap JR.null])
    (field [f_pageContext JR.null])
    (define/public (jm_send_0)
    (let ([_adminEmailSubject JR.null][_adminEmailTextBody JR.null][_adminBasicEmailInfo JR.null][_adminEmailInfo JR.null][_adminUserEmailEventHandler JR.null])
      (let/ec jreturn
        (set! _adminEmailSubject (JR.send (JR.get-field f_hashMap this) jm_get_1 "Subject"))
        (set! _adminEmailTextBody (JR.send (JR.get-field f_hashMap this) jm_get_1 "Body"))
        (set! _adminBasicEmailInfo (AdminEmailInfo.jnew_2 _adminEmailSubject _adminEmailTextBody))
        (set! _adminEmailInfo (EmailInfo.jnew_1 _adminBasicEmailInfo))
        (set! _adminUserEmailEventHandler (JR.send (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) (UserEmailEventNameData.jstatic_INSTALLER)))
        (JR.send _adminUserEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_INSTALLER) _adminEmailInfo))))))
(define (BasicTextEmailHelper.jclassValue) BasicTextEmailHelper%)
(JR.registerType "BasicTextEmailHelper" BasicTextEmailHelper%)

(JR.registerClass! BasicTextEmailHelper% TagHelper% #f)

(define (BasicTextEmailHelper.jinit_2 this _hashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pageContext this _pageContext)
        (JR.set-field! f_hashMap this _hashMap))))
(define (BasicTextEmailHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new BasicTextEmailHelper% [jclass "BasicTextEmailHelper"]))
  (BasicTextEmailHelper.jinit_2 this _hashMap _pageContext)
  this)



