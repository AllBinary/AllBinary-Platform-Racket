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
  "../../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../../java/io/PrintStream.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/util/Properties.rkt"
  "./EmailInterface.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./EmailData.rkt" (EmailData.jstatic_SERVER EmailData.jstatic_FROM EmailData.jstatic_TO EmailData.jstatic_CC EmailData.jstatic_BCC EmailData.jstatic_SUBJECT EmailData.jstatic_CONTENT EmailData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "./EmailInterface.rkt"))

(define Email%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.Email")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_msg JR.null])
    (field [f_properties JR.null])
    (field [f_bs JR.null])
    (field [f_isDebug #f])
    (define/public (jm_init_7 _from _to _subject _server _textBody _htmlAttachment _contentBase)
    (let ([_stringValidationUtil JR.null][_mimeBodyParts JR.null][_internetHeaders JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "emailConstructor" _e)))
            (raise _e)))])
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (set! _mimeBodyParts (JR.newArray JR.null (if (not (JR.send _stringValidationUtil jm_isEmpty_1 _htmlAttachment)) 2 1)))
            (vector-set! _mimeBodyParts 0 (MimeBodyPart.jnew_0))
            (JR.send (vector-ref _mimeBodyParts 0) jm_setText_1 _textBody)
            (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _htmlAttachment))
                (begin
                (set! _internetHeaders (InternetHeaders.jnew_0))
                (JR.send _internetHeaders jm_addHeader_2 "Content-Type" "text/html")
                (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _contentBase))
                    (begin
                    (JR.send _internetHeaders jm_addHeader_2 "Content-Base" _contentBase)))
                (vector-set! _mimeBodyParts 1 (MimeBodyPart.jnew_2 _internetHeaders (JR.getBytes _htmlAttachment)))))
            (JR.send this jm_init_8 _server JR.null (vector (InternetAddress.jnew_1 _from)) (vector (InternetAddress.jnew_1 _to)) JR.null JR.null _subject _mimeBodyParts)))))
    (define/public (jm_init_8 _server _authenticator _addresses_from _addresses_to _addresses_cc _addresses_bcc _subject _mimeBodyParts)
    (let ([_hostName JR.null][_session JR.null][_printStream JR.null][_mimeMultipart JR.null][_i JR.null])
      (let/ec jreturn
        (JR.set-field! f_properties this (Properties.jnew_0))
        (JR.send (JR.get-field f_properties this) jm_put_2 (Email.jstatic_SMTP_HOST) _server)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Continuing on Exception: Unable to get HostName" this "init()" _e)))
            (JR.send (JR.get-field f_properties this) jm_put_2 (Email.jstatic_SMTP_LOCAL_HOST) "FakeHostName")))])
            (set! _hostName (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _hostName)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Unable to get HostName so using fake" this "init()")))
                (JR.send (JR.get-field f_properties this) jm_put_2 (Email.jstatic_SMTP_LOCAL_HOST) "FakeHostName"))))
        (when (JR.get-field f_isDebug this)
            (begin
            (JR.send (JR.get-field f_properties this) jm_put_2 (Email.jstatic_DEBUG) "true")))
        (set! _session (Session.jm_getInstance_2 (JR.get-field f_properties this) _authenticator))
        (when (JR.get-field f_isDebug this)
            (begin
            (JR.send _session jm_setDebug_1 #t)
            (JR.set-field! f_bs this (ByteArrayOutputStream.jnew_0))
            (set! _printStream (PrintStream.jnew_1 (JR.get-field f_bs this)))
            (JR.send _session jm_setDebugOut_1 _printStream)))
        (JR.set-field! f_msg this (MimeMessage.jnew_1 _session))
        (JR.send (JR.get-field f_msg this) jm_addFrom_1 _addresses_from)
        (JR.send (JR.get-field f_msg this) jm_setRecipients_2 (JR.get-field f_TO (Message.jstatic_RecipientType)) _addresses_to)
        (JR.send (JR.get-field f_msg this) jm_setRecipients_2 (JR.get-field f_CC (Message.jstatic_RecipientType)) _addresses_cc)
        (JR.send (JR.get-field f_msg this) jm_setRecipients_2 (JR.get-field f_BCC (Message.jstatic_RecipientType)) _addresses_bcc)
        (JR.send (JR.get-field f_msg this) jm_setSubject_1 _subject)
        (set! _mimeMultipart (MimeMultipart.jnew_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _mimeBodyParts))
                (let/ec jcontinue
            (JR.send _mimeMultipart jm_addBodyPart_1 (vector-ref _mimeBodyParts _i)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send (JR.get-field f_msg this) jm_setContent_1 _mimeMultipart))))
    (define/public (jm_getMimeMessage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_msg this)))))
    (define/public (jm_getDebugInfo_0)
    (let ()
      (let/ec jreturn
        (if (JR.get-field f_isDebug this)
            (begin
            (jreturn (JR.concat "More Logging Before This To Standard Out: " (JR.str (JR.copyString (JR.send (JR.get-field f_bs this) jm_toString_0))))))
            (begin
            (jreturn "Debugging Is Off"))))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat "\nHashMap: " (JR.send (JR.send this jm_toHashMap_0) jm_toString_0))))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null][_addresses JR.null][_index JR.null][_mimeMultipart JR.null][_content JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toHashMap()" _e)))
            (raise _e)))])
            (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _hashMap jm_put_2 (EmailData.jstatic_SERVER) (JR.send (JR.get-field f_properties this) jm_get_1 (Email.jstatic_SMTP_HOST)))
            (set! _addresses (JR.send (JR.get-field f_msg this) jm_getFrom_0))
            (when (not (JR.null? _addresses))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.length _addresses))
                        (let/ec jcontinue
                    (JR.send _hashMap jm_put_2 (EmailData.jstatic_FROM) (JR.toString (vector-ref _addresses _index))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (set! _addresses (JR.send (JR.get-field f_msg this) jm_getRecipients_1 (JR.get-field f_TO (Message.jstatic_RecipientType))))
            (when (not (JR.null? _addresses))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.length _addresses))
                        (let/ec jcontinue
                    (JR.send _hashMap jm_put_2 (EmailData.jstatic_TO) (JR.toString (vector-ref _addresses _index))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (set! _addresses (JR.send (JR.get-field f_msg this) jm_getRecipients_1 (JR.get-field f_CC (Message.jstatic_RecipientType))))
            (when (not (JR.null? _addresses))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.length _addresses))
                        (let/ec jcontinue
                    (JR.send _hashMap jm_put_2 (EmailData.jstatic_CC) (JR.toString (vector-ref _addresses _index))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (set! _addresses (JR.send (JR.get-field f_msg this) jm_getRecipients_1 (JR.get-field f_BCC (Message.jstatic_RecipientType))))
            (when (not (JR.null? _addresses))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.length _addresses))
                        (let/ec jcontinue
                    (JR.send _hashMap jm_put_2 (EmailData.jstatic_BCC) (JR.toString (vector-ref _addresses _index))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (JR.send _hashMap jm_put_2 (EmailData.jstatic_SUBJECT) (JR.send (JR.get-field f_msg this) jm_getSubject_0))
            (set! _mimeMultipart (JR.send (JR.get-field f_msg this) jm_getContent_0))
            (when (not (JR.null? _mimeMultipart))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.send _mimeMultipart jm_getCount_0))
                        (let/ec jcontinue
                    (set! _content (JR.send (JR.send _mimeMultipart jm_getBodyPart_1 _index) jm_getContent_0))
                    (JR.send _hashMap jm_put_2 (EmailData.jstatic_CONTENT) _content))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (jreturn _hashMap)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (EmailData.jstatic_NAME) (JR.send this jm_toHashMap_0)))
        (jreturn _node))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (CommonStrings.jm_getInstance_0)))))))))
(define (Email.jclassValue) Email%)
(JR.registerType "Email" Email%)

(define Email.jcell_DEBUG 'jnone)
(define (Email.jstatic_DEBUG)
  (when (eq? Email.jcell_DEBUG 'jnone) (set! Email.jcell_DEBUG "mail.debug"))
  Email.jcell_DEBUG)
(define (Email.jsetstatic_DEBUG value) (set! Email.jcell_DEBUG value))

(define Email.jcell_SMTP_HOST 'jnone)
(define (Email.jstatic_SMTP_HOST)
  (when (eq? Email.jcell_SMTP_HOST 'jnone) (set! Email.jcell_SMTP_HOST "mail.smtp.host"))
  Email.jcell_SMTP_HOST)
(define (Email.jsetstatic_SMTP_HOST value) (set! Email.jcell_SMTP_HOST value))

(define Email.jcell_SMTP_PORT 'jnone)
(define (Email.jstatic_SMTP_PORT)
  (when (eq? Email.jcell_SMTP_PORT 'jnone) (set! Email.jcell_SMTP_PORT "mail.smtp.port"))
  Email.jcell_SMTP_PORT)
(define (Email.jsetstatic_SMTP_PORT value) (set! Email.jcell_SMTP_PORT value))

(define Email.jcell_SMTP_USER 'jnone)
(define (Email.jstatic_SMTP_USER)
  (when (eq? Email.jcell_SMTP_USER 'jnone) (set! Email.jcell_SMTP_USER "mail.smtp.user"))
  Email.jcell_SMTP_USER)
(define (Email.jsetstatic_SMTP_USER value) (set! Email.jcell_SMTP_USER value))

(define Email.jcell_SMTP_RETURN_ADDRESS 'jnone)
(define (Email.jstatic_SMTP_RETURN_ADDRESS)
  (when (eq? Email.jcell_SMTP_RETURN_ADDRESS 'jnone) (set! Email.jcell_SMTP_RETURN_ADDRESS "mail.from"))
  Email.jcell_SMTP_RETURN_ADDRESS)
(define (Email.jsetstatic_SMTP_RETURN_ADDRESS value) (set! Email.jcell_SMTP_RETURN_ADDRESS value))

(define Email.jcell_SMTP_LOCAL_HOST 'jnone)
(define (Email.jstatic_SMTP_LOCAL_HOST)
  (when (eq? Email.jcell_SMTP_LOCAL_HOST 'jnone) (set! Email.jcell_SMTP_LOCAL_HOST "mail.smtp.localhost"))
  Email.jcell_SMTP_LOCAL_HOST)
(define (Email.jsetstatic_SMTP_LOCAL_HOST value) (set! Email.jcell_SMTP_LOCAL_HOST value))

(define (Email.jinit_7 this _from _to _subject _server _textBody _htmlAttachment _contentBase)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isDebug this #f)
        (JR.send this jm_init_7 _from _to _subject _server _textBody _htmlAttachment _contentBase))))
(define (Email.jnew_7 _from _to _subject _server _textBody _htmlAttachment _contentBase)
  (define this (new Email% [jclass "Email"]))
  (Email.jinit_7 this _from _to _subject _server _textBody _htmlAttachment _contentBase)
  this)

(define (Email.jinit_8 this _from _to _subject _server _textBody _htmlAttachment _contentBase _isDebug)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isDebug this _isDebug)
        (JR.send this jm_init_7 _from _to _subject _server _textBody _htmlAttachment _contentBase))))
(define (Email.jnew_8 _from _to _subject _server _textBody _htmlAttachment _contentBase _isDebug)
  (define this (new Email% [jclass "Email"]))
  (Email.jinit_8 this _from _to _subject _server _textBody _htmlAttachment _contentBase _isDebug)
  this)



