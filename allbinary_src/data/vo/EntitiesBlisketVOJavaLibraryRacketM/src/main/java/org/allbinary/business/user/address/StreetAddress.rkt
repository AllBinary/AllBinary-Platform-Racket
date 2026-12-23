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
;; package org.allbinary.business.user.address

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/util/Set.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./StreetAddressData.rkt" (StreetAddressData.jstatic_DEFAULT StreetAddressData.jstatic_MIN StreetAddressData.jstatic_MAX StreetAddressData.jstatic_FORM StreetAddressData.jstatic_ID StreetAddressData.jstatic_NAME StreetAddressData.jstatic_STREET StreetAddressData.jstatic_CITY StreetAddressData.jstatic_STATE StreetAddressData.jstatic_CODE StreetAddressData.jstatic_COUNTRY StreetAddressData.jstatic_ADDRESS)])
(provide (all-defined-out))

(define StreetAddress%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.address.StreetAddress")
    (field [f_logUtil JR.null])
    (field [f_id JR.null])
    (field [f_name JR.null])
    (field [f_street JR.null])
    (field [f_city JR.null])
    (field [f_state JR.null])
    (field [f_code JR.null])
    (field [f_country JR.null])
    (field [f_isDefault #f])
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Created Address: \n" (JR.str (JR.send this jm_toHashMap_0))) this "log"))))))
    (define/public (jm_setId_1 _id)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this _id))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_setStreet_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_street this _value))))
    (define/public (jm_setCity_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_city this _value))))
    (define/public (jm_setState_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_state this _value))))
    (define/public (jm_setCode_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_code this _value))))
    (define/public (jm_setCountry_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_country this _value))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getStreet_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_street this)))))
    (define/public (jm_getCity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_city this)))))
    (define/public (jm_getState_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_state this)))))
    (define/public (jm_getCode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_code this)))))
    (define/public (jm_getCountry_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_country this)))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))
    (define/public (jm_isDefault_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isDefault this)))))
    (define/public (jm_isEmpty_0)
    (let ([_EMPTY_STRING JR.null])
      (let/ec jreturn
        (set! _EMPTY_STRING (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (when (and (and (and (and (and (and (and (and (and (and (and (JR.null? (JR.send this jm_getName_0)) (eq? (JR.compareTo (JR.send this jm_getName_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getStreet_0))) (eq? (JR.compareTo (JR.send this jm_getStreet_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getCity_0))) (eq? (JR.compareTo (JR.send this jm_getCity_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getState_0))) (eq? (JR.compareTo (JR.send this jm_getState_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getCode_0))) (eq? (JR.compareTo (JR.send this jm_getCode_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getCountry_0))) (eq? (JR.compareTo (JR.send this jm_getCountry_0) _EMPTY_STRING) 0))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_isValid_0)
    (let ([_EMPTY_STRING JR.null])
      (let/ec jreturn
        (set! _EMPTY_STRING (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (when (or (or (or (or (or (or (or (or (or (or (or (JR.null? (JR.send this jm_getName_0)) (eq? (JR.compareTo (JR.send this jm_getName_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getStreet_0))) (eq? (JR.compareTo (JR.send this jm_getStreet_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getCity_0))) (eq? (JR.compareTo (JR.send this jm_getCity_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getState_0))) (eq? (JR.compareTo (JR.send this jm_getState_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getCode_0))) (eq? (JR.compareTo (JR.send this jm_getCode_0) _EMPTY_STRING) 0)) (JR.null? (JR.send this jm_getCountry_0))) (eq? (JR.compareTo (JR.send this jm_getCountry_0) _EMPTY_STRING) 0))
            (begin
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null][_stringValidationUtil JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Address Failed To Validate - All fields must contain data.<br></br>")
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send this jm_getName_0) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Please enter a valid name")
            (JR.send _stringBuffer jm_append_1 "<br></br>")))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send this jm_getStreet_0) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Please enter a valid street")
            (JR.send _stringBuffer jm_append_1 "<br></br>")))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send this jm_getCity_0) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Please enter a valid city")
            (JR.send _stringBuffer jm_append_1 "<br></br>")))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send this jm_getState_0) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Please enter a valid state")
            (JR.send _stringBuffer jm_append_1 "<br></br>")))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send this jm_getCode_0) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Please enter a valid zipcode")
            (JR.send _stringBuffer jm_append_1 "<br></br>")))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send this jm_getCountry_0) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Please enter a valid country")
            (JR.send _stringBuffer jm_append_1 "<br></br>")))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ([_node JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "toValidationInfoNode" _e)))
            (jreturn JR.null)))])
            (set! _node (JR.send _document jm_createElement_1 (StreetAddressData.jstatic_FORM)))
            (JR.send _node jm_appendChild_1 (JR.send this jm_toXmlNode_1 _document))
            (jreturn _node)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (StreetAddressData.jstatic_ID) (JR.get-field f_id this))
        (JR.send _hashMap jm_put_2 (StreetAddressData.jstatic_NAME) (JR.get-field f_name this))
        (JR.send _hashMap jm_put_2 (StreetAddressData.jstatic_STREET) (JR.get-field f_street this))
        (JR.send _hashMap jm_put_2 (StreetAddressData.jstatic_CITY) (JR.get-field f_city this))
        (JR.send _hashMap jm_put_2 (StreetAddressData.jstatic_STATE) (JR.get-field f_state this))
        (JR.send _hashMap jm_put_2 (StreetAddressData.jstatic_CODE) (JR.get-field f_code this))
        (JR.send _hashMap jm_put_2 (StreetAddressData.jstatic_COUNTRY) (JR.get-field f_country this))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_stringUtil JR.null][_hashMap JR.null][_keySet JR.null][_keyArray JR.null][_size JR.null][_node JR.null][_name JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _hashMap (JR.send this jm_toHashMap_0))
        (set! _keySet (JR.send _hashMap jm_keySet_0))
        (set! _keyArray (JR.send _keySet jm_toArray_0))
        (set! _size (JR.length _keyArray))
        (set! _node (JR.send _document jm_createElement_1 (StreetAddressData.jstatic_ADDRESS)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _name (vector-ref _keyArray _i))
            (set! _value (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 _name)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))))
(define (StreetAddress.jclassValue) StreetAddress%)
(JR.registerType "StreetAddress" StreetAddress%)

(define (StreetAddress.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ()
      (let/ec jreturn (void))))
(define (StreetAddress.jnew_0)
  (define this (new StreetAddress% [jclass "StreetAddress"]))
  (StreetAddress.jinit_0 this)
  this)

(define (StreetAddress.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (is-a? jp1 StreetAddress%)))
         ((lambda (_streetAddress)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this (JR.send _streetAddress jm_getId_0))
        (JR.set-field! f_name this (JR.send _streetAddress jm_getName_0))
        (JR.set-field! f_street this (JR.send _streetAddress jm_getStreet_0))
        (JR.set-field! f_city this (JR.send _streetAddress jm_getCity_0))
        (JR.set-field! f_state this (JR.send _streetAddress jm_getState_0))
        (JR.set-field! f_code this (JR.send _streetAddress jm_getCode_0))
        (JR.set-field! f_country this (JR.send _streetAddress jm_getCountry_0))
        (JR.set-field! f_isDefault this (JR.send _streetAddress jm_isDefault_0))
        (JR.send this jm_log_0)))) jp1)]
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ([_nameNode JR.null][_streetNode JR.null][_cityNode JR.null][_stateNode JR.null][_codeNode JR.null][_countryNode JR.null])
      (let/ec jreturn
        (set! _nameNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_NAME) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_name this (DomNodeHelper.jm_getTextNodeValue_1 _nameNode))
        (set! _streetNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_STREET) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_street this (DomNodeHelper.jm_getTextNodeValue_1 _streetNode))
        (set! _cityNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_CITY) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_city this (DomNodeHelper.jm_getTextNodeValue_1 _cityNode))
        (set! _stateNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_STATE) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_state this (DomNodeHelper.jm_getTextNodeValue_1 _stateNode))
        (set! _codeNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_CODE) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_code this (DomNodeHelper.jm_getTextNodeValue_1 _codeNode))
        (set! _countryNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_COUNTRY) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_country this (DomNodeHelper.jm_getTextNodeValue_1 _countryNode))
        (JR.send this jm_log_0)))) jp1)]
        [(and (JR.namedInstance? jp1 "HttpServletRequest"))
         ((lambda (_request)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setId_1 (JR.send _request jm_getParameter_1 (StreetAddressData.jstatic_ID)))
        (JR.send this jm_setName_1 (JR.send _request jm_getParameter_1 (StreetAddressData.jstatic_NAME)))
        (JR.send this jm_setStreet_1 (JR.send _request jm_getParameter_1 (StreetAddressData.jstatic_STREET)))
        (JR.send this jm_setCity_1 (JR.send _request jm_getParameter_1 (StreetAddressData.jstatic_CITY)))
        (JR.send this jm_setState_1 (JR.send _request jm_getParameter_1 (StreetAddressData.jstatic_STATE)))
        (JR.send this jm_setCode_1 (JR.send _request jm_getParameter_1 (StreetAddressData.jstatic_CODE)))
        (JR.send this jm_setCountry_1 (JR.send _request jm_getParameter_1 (StreetAddressData.jstatic_COUNTRY)))
        (JR.send this jm_log_0)))) jp1)]
        [else
         ((lambda (_address)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ([_def JR.null])
      (let/ec jreturn
        (JR.set-field! f_id this (JR.send _address jm_get_1 (StreetAddressData.jstatic_ID)))
        (JR.set-field! f_name this (JR.send _address jm_get_1 (StreetAddressData.jstatic_NAME)))
        (JR.set-field! f_street this (JR.send _address jm_get_1 (StreetAddressData.jstatic_STREET)))
        (JR.set-field! f_city this (JR.send _address jm_get_1 (StreetAddressData.jstatic_CITY)))
        (JR.set-field! f_state this (JR.send _address jm_get_1 (StreetAddressData.jstatic_STATE)))
        (JR.set-field! f_code this (JR.send _address jm_get_1 (StreetAddressData.jstatic_CODE)))
        (JR.set-field! f_country this (JR.send _address jm_get_1 (StreetAddressData.jstatic_COUNTRY)))
        (set! _def (JR.send _address jm_get_1 (StreetAddressData.jstatic_DEFAULT)))
        (if (and (not (JR.null? _def)) (eq? (JR.compareTo _def (StreetAddressData.jstatic_DEFAULT)) 0))
            (begin
            (JR.set-field! f_isDefault this #t))
            (begin
            (JR.set-field! f_isDefault this #f)))
        (JR.send this jm_log_0)))) jp1)]))

(define (StreetAddress.jnew_1 jp1)
  (define this (new StreetAddress% [jclass "StreetAddress"]))
  (StreetAddress.jinit_1 this jp1)
  this)

(define (StreetAddress.jinit_6 this _name _street _city _state _code _country)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_street this _street)
        (JR.set-field! f_city this _city)
        (JR.set-field! f_state this _state)
        (JR.set-field! f_code this _code)
        (JR.set-field! f_country this _country)
        (JR.send this jm_log_0))))
(define (StreetAddress.jnew_6 _name _street _city _state _code _country)
  (define this (new StreetAddress% [jclass "StreetAddress"]))
  (StreetAddress.jinit_6 this _name _street _city _state _code _country)
  this)



