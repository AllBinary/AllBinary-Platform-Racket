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
  "./AbeLicenseInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./AbeClientInformationData.rkt" (AbeClientInformationData.jm_getInstance_0)])
(lazy-require ["./LicenseTypeFactory.rkt" (LicenseTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AbeLicenseInterface.rkt"))

(define AbeClientLicense%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.AbeClientLicense")
    (field [f_hashtable JR.null])
    (field [f_id JR.null])
    (field [f_servers JR.null])
    (field [f_special JR.null])
    (field [f_licenseType JR.null])
    (define/public (jm_hasKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isValid_0)))))
    (define/public (jm_getKey_1 _keyName)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_hashtable this) jm_get_1 _keyName)))))
    (define/public (jm_getLicenseId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))
    (define/public (jm_getServers_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_servers this)))))
    (define/public (jm_isValid_0)
    (let ([_stringValidationUtil JR.null])
      (let/ec jreturn
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send this jm_getKey_1 (JR.get-field f_KEY (AbeClientInformationData.jm_getInstance_0)))))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_BREAK JR.null][_serverVector JR.null][_size JR.null][_nextServerString JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _BREAK "<br/>")
        (JR.send _stringBuffer jm_append_1 "License Id: ")
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getLicenseId_0))
        (JR.send _stringBuffer jm_append_1 _BREAK)
        (JR.send _stringBuffer jm_append_1 "Is Valid: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isValid_0))
        (JR.send _stringBuffer jm_append_1 _BREAK)
        (JR.send _stringBuffer jm_append_1 "Keys: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_hashtable this) jm_toString_0))
        (JR.send _stringBuffer jm_append_1 _BREAK)
        (set! _serverVector (JR.send this jm_getServers_0))
        (set! _size (JR.send _serverVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextServerString (JR.send _serverVector jm_get_1 _index))
            (JR.send _stringBuffer jm_append_1 "Server: ")
            (JR.send _stringBuffer jm_append_1 _nextServerString)
            (JR.send _stringBuffer jm_append_1 _BREAK))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_setSpecial_1 _special)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special this _special))))
    (define/public (jm_getSpecial_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special this)))))
    (define/public (jm_getLicenseType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_licenseType this)))))))
(define (AbeClientLicense.jclassValue) AbeClientLicense%)
(JR.registerType "AbeClientLicense" AbeClientLicense%)

(define (AbeClientLicense.jinit_1 this _hashtable)
    
    
    
    
    
    (let ([_abeClientInformationData JR.null][_keyValue JR.null][_vector JR.null][_size JR.null][_index JR.null][_stringUtil JR.null][_licenseTypeString JR.null])
      (let/ec jreturn
        (JR.set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
        (set! _abeClientInformationData (AbeClientInformationData.jm_getInstance_0))
        (set! _keyValue (JR.send _hashtable jm_get_1 (JR.get-field f_KEY _abeClientInformationData)))
        (when (not (JR.null? _keyValue))
            (begin
            (when (string? _keyValue)
                (begin
                (JR.send (JR.get-field f_hashtable this) jm_put_2 (JR.get-field f_KEY _abeClientInformationData) _keyValue)))))
        (JR.set-field! f_id this (JR.send _hashtable jm_get_1 (JR.get-field f_LICENSEID _abeClientInformationData)))
        (set! _vector (JR.send _hashtable jm_get_1 (JR.get-field f_LICENSESERVERS _abeClientInformationData)))
        (JR.set-field! f_servers this (BasicArrayListD.jnew_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_servers this) jm_add_1 (JR.send _vector jm_get_1 _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.send this jm_setSpecial_1 (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashtable jm_get_1 (JR.get-field f_SPECIAL _abeClientInformationData))))
        (set! _licenseTypeString (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashtable jm_get_1 (JR.get-field f_LICENSE_TYPE _abeClientInformationData))))
        (JR.set-field! f_licenseType this (JR.send (LicenseTypeFactory.jm_getInstance_0) jm_getInstance_1 _licenseTypeString)))))
(define (AbeClientLicense.jnew_1 _hashtable)
  (define this (new AbeClientLicense% [jclass "AbeClientLicense"]))
  (AbeClientLicense.jinit_1 this _hashtable)
  this)

(define (AbeClientLicense.jm_hasRequiredKeys_1 _resultHashtable)
    (let ([_abeClientInformationData JR.null])
      (let/ec jreturn
        (set! _abeClientInformationData (AbeClientInformationData.jm_getInstance_0))
        (if (and (and (and (JR.send _resultHashtable jm_containsKey_1 (JR.get-field f_LICENSEID _abeClientInformationData)) (JR.send _resultHashtable jm_containsKey_1 (JR.get-field f_LICENSESERVERS _abeClientInformationData))) (JR.send _resultHashtable jm_containsKey_1 (JR.get-field f_KEY _abeClientInformationData))) (JR.send _resultHashtable jm_containsKey_1 (JR.get-field f_LICENSE_TYPE _abeClientInformationData)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))



