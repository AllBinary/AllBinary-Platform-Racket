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
;; package org.allbinary.business.user.password

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/util/Random.rkt"
  "../../../../../java/lang/Integer.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_MAXLEN UserData.jstatic_SECRET UserData.jstatic_PASSWORD)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/SuperCrypt.rkt" (SuperCrypt.jnew_1 SuperCrypt.jstatic_KEYMAX)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define Password%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.password.Password")
    (field [f_logUtil JR.null])
    (field [f_password JR.null])
    (define/public (jm_set_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_password this _value))))
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_password this)))))
    (define/public (jm_isValid_0)
    (let ([_commonStrings JR.null][_valid JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VALIDATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" "Password" (JR.get-field f_IS_VALID _commonStrings) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VALIDATION (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Password: " (JR.get-field f_password this)) this (JR.get-field f_IS_VALID _commonStrings))))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 (JR.get-field f_password this) 6 (UserData.jstatic_MAXLEN)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VALIDATION (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Password is invalid" this (JR.get-field f_IS_VALID _commonStrings))))
                (set! _valid #f)))
            (jreturn _valid)))))
    (define/public (jm_getValidationInfo_0)
    (let ([_stringUtil JR.null])
      (let/ec jreturn
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 (JR.get-field f_password this) 6 (UserData.jstatic_MAXLEN)))
            (begin
            (jreturn "Please enter a Password with more than 6 characters.<br />")))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (jreturn (JR.get-field f_EMPTY_STRING _stringUtil)))))
    (define/public (jm_toVector_1 _secret)
    (let ([_random JR.null][_vector JR.null])
      (let/ec jreturn
        (JR.set-field! f_password this (JR.send (StringUtil.jm_getInstance_0) jm_getNonNull_1 (JR.get-field f_password this)))
        (set! _random (JR.send (Random.jnew_0) jm_nextInt_1 (SuperCrypt.jstatic_KEYMAX)))
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.str _random))
        (JR.send _vector jm_add_1 _secret)
        (JR.send _vector jm_add_1 (JR.send (SuperCrypt.jnew_1 _random) jm_encrypt_1 (JR.get-field f_password this)))
        (jreturn _vector))))
    (define/public (jm_toHashMap_1 _secret)
    (let ([_values JR.null][_random JR.null])
      (let/ec jreturn
        (JR.set-field! f_password this (JR.send (StringUtil.jm_getInstance_0) jm_getNonNull_1 (JR.get-field f_password this)))
        (set! _values (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _random (JR.send (Random.jnew_0) jm_nextInt_1 (SuperCrypt.jstatic_KEYMAX)))
        (JR.send _values jm_put_2 (JR.get-field f_ENCRYPTION (EntryData.jm_getInstance_0)) (JR.str _random))
        (JR.send _values jm_put_2 (UserData.jstatic_SECRET) _secret)
        (JR.send _values jm_put_2 (UserData.jstatic_PASSWORD) (JR.send (SuperCrypt.jnew_1 _random) jm_encrypt_1 (JR.get-field f_password this)))
        (jreturn _values))))))
(define (Password.jclassValue) Password%)
(JR.registerType "Password" Password%)

(define (Password.jinit_1 this _password)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_password this _password))))
(define (Password.jnew_1 _password)
  (define this (new Password% [jclass "Password"]))
  (Password.jinit_1 this _password)
  this)



