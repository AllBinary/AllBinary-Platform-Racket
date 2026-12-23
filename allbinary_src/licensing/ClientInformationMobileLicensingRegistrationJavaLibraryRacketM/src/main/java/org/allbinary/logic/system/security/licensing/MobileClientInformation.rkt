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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "./AbeClientInformation.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/licensing/registration/RegistrationConfiguration.rkt" (RegistrationConfiguration.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./PartnerIdentifierFileUtil.rkt" (PartnerIdentifierFileUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AbeClientInformation.rkt"))

(define MobileClientInformation%
  (class AbeClientInformation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.MobileClientInformation")
    (define/override (jm_toHashtable_0)
    (let ([_hashtable JR.null][_registrationConfiguration JR.null])
      (let/ec jreturn
        (set! _hashtable (super jm_toHashtable_0))
        (set! _registrationConfiguration (RegistrationConfiguration.jm_getInstance_0))
        (JR.send _hashtable jm_put_2 (JR.get-field f_NAME _registrationConfiguration) (JR.send _registrationConfiguration jm_getRegistrationCode_0))
        (jreturn _hashtable))))))
(define (MobileClientInformation.jclassValue) MobileClientInformation%)
(JR.registerType "MobileClientInformation" MobileClientInformation%)

(JR.registerClass! MobileClientInformation% AbeClientInformation% #f)

(define MobileClientInformation.jcell_DESC 'jnone)
(define (MobileClientInformation.jstatic_DESC)
  (when (eq? MobileClientInformation.jcell_DESC 'jnone) (set! MobileClientInformation.jcell_DESC "Mobile"))
  MobileClientInformation.jcell_DESC)
(define (MobileClientInformation.jsetstatic_DESC value)
  (JR.clinitChain AbeClientInformation%) (set! MobileClientInformation.jcell_DESC value))

(define MobileClientInformation.jcell_ANDROID_DESC 'jnone)
(define (MobileClientInformation.jstatic_ANDROID_DESC)
  (JR.clinitChain AbeClientInformation%)
  (when (eq? MobileClientInformation.jcell_ANDROID_DESC 'jnone) (set! MobileClientInformation.jcell_ANDROID_DESC (JR.concat "Android" (MobileClientInformation.jstatic_DESC))))
  MobileClientInformation.jcell_ANDROID_DESC)
(define (MobileClientInformation.jsetstatic_ANDROID_DESC value)
  (JR.clinitChain AbeClientInformation%) (set! MobileClientInformation.jcell_ANDROID_DESC value))

(define (MobileClientInformation.jinit_4 this _name _version _specialName _shortName)
  (AbeClientInformation.jinit_4 this _name _version (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _specialName) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.send (PartnerIdentifierFileUtil.jm_getInstance_0) jm_get_0)) jm_toString_0) _shortName)
    (let ([_string JR.null][_number JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (void)
        (set! _string (JR.send this jm_getSpecialName_0))
        (set! _number (JR.substring _string (JR.i32 (- (string-length _string) 1))))
        (when (JR.null? (Integer.jm_getInteger_1 _number))
            (begin
            (JR.send this jm_setHardSale_1 #f)))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (if (JR.send this jm_isHardSale_0)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Use Hard Coded Selling" this (JR.get-field f_CONSTRUCTOR _commonStrings)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Don't Use Hard Coded Selling" this (JR.get-field f_CONSTRUCTOR _commonStrings)))))))
(define (MobileClientInformation.jnew_4 _name _version _specialName _shortName)
  (JR.clinitChain AbeClientInformation%)
  (define this (new MobileClientInformation% [jclass "MobileClientInformation"]))
  (MobileClientInformation.jinit_4 this _name _version _specialName _shortName)
  this)



