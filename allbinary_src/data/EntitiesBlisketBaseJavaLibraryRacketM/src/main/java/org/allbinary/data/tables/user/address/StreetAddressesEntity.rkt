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
;; package org.allbinary.data.tables.user.address

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/Calendar.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "../../../../../../java/lang/Long.rkt"
  "./StreetAddressesEntityInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/business/user/address/StreetAddressData.rkt" (StreetAddressData.jstatic_DEFAULT StreetAddressData.jstatic_NAME StreetAddressData.jstatic_STREET StreetAddressData.jstatic_CITY StreetAddressData.jstatic_STATE StreetAddressData.jstatic_CODE StreetAddressData.jstatic_COUNTRY StreetAddressData.jstatic_ID)])
(lazy-require ["../../../../../../org/allbinary/data/tables/TableDataFactory.rkt" (TableDataFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./StreetAddressesEntityInterface.rkt"))

(define StreetAddressesEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.address.StreetAddressesEntity")
    (inherit/super jm_deleteWhere_1 jm_insert_1 jm_getLargestIntegerInColumnWhere_3 jm_getRows_1 jm_getRow_1 jm_updateWhere_2 jm_createTable_1)
    (field [f_userName JR.null])
    (define/public (jm_remove_1 _index)
    (let ([_whereHashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "remove" _e)))))])
            (set! _whereHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereHashMap jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
            (JR.send _whereHashMap jm_put_2 (StreetAddressData.jstatic_ID) (JR.str _index))
            (super jm_deleteWhere_1 _whereHashMap)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "remove")))))))
    (define/public (jm_add_1 _address)
    (let ()
      (let/ec jreturn
        (JR.send this jm_add_2 _address (JR.get-field f_INTEGER_MAX_VALUE_STRING (TableDataFactory.jm_getInstance_0))))))
    (define/public (jm_add_2 _address _index)
    (let ([_values JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "add" _e)))))])
            (set! _values (BasicArrayListD.jnew_0))
            (JR.send _values jm_add_1 _index)
            (JR.send _values jm_add_1 (JR.get-field f_userName this))
            (JR.send _values jm_add_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (JR.send _values jm_add_1 (JR.send _address jm_getName_0))
            (JR.send _values jm_add_1 (JR.send _address jm_getStreet_0))
            (JR.send _values jm_add_1 (JR.send _address jm_getCity_0))
            (JR.send _values jm_add_1 (JR.send _address jm_getState_0))
            (JR.send _values jm_add_1 (JR.send _address jm_getCode_0))
            (JR.send _values jm_add_1 (JR.send _address jm_getCountry_0))
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
            (JR.send _values jm_add_1 _time)
            (super jm_insert_1 _values)
            (JR.send this jm_setDefault_1 (JR.send this jm_getLastId_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "add")))))))
    (define/public (jm_update_1 _address)
    (let ([_addressHashMap JR.null][_whereKeyValuePairs JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "add" _e)))))])
            (set! _addressHashMap (JR.send _address jm_toHashMap_0))
            (set! _whereKeyValuePairs (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereKeyValuePairs jm_put_2 (StreetAddressData.jstatic_ID) (JR.send _address jm_getId_0))
            (JR.send _whereKeyValuePairs jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
            (super jm_updateWhere_2 _whereKeyValuePairs _addressHashMap)
            (JR.send this jm_setDefault_1 (JR.send _address jm_getId_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "update")))))))
    (define/public (jm_getLastId_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getLargestIntegerInColumnWhere_3 (StreetAddressData.jstatic_ID) (UserData.jstatic_USERNAME) (JR.get-field f_userName this))))))
    (define/public (jm_get_0)
    (let ([_streetAddressVector JR.null][_keyAndValue JR.null][_addressList JR.null][_size JR.null][_addressHashMap JR.null][_streetAddress JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (set! _streetAddressVector (BasicArrayListD.jnew_0))
            (set! _keyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _keyAndValue jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
            (set! _addressList (super jm_getRows_1 _keyAndValue))
            (set! _size (JR.send _addressList jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _addressHashMap (JR.send _addressList jm_get_1 _index))
                (set! _streetAddress (StreetAddress.jnew_1 _addressHashMap))
                (when (not (JR.null? _streetAddress))
                    (begin
                    (JR.send _streetAddressVector jm_add_1 _streetAddress))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _streetAddressVector)))))
    (define/public (jm_get_1 _index)
    (let ([_keyAndValue JR.null][_addressHashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (set! _keyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _keyAndValue jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
            (JR.send _keyAndValue jm_put_2 (StreetAddressData.jstatic_ID) (JR.str _index))
            (set! _addressHashMap (super jm_getRow_1 _keyAndValue))
            (if (not (JR.null? _addressHashMap))
                (begin
                (jreturn (StreetAddress.jnew_1 _addressHashMap)))
                (begin
                (jreturn JR.null)))))))
    (define/public (jm_getDefault_0)
    (let ([_addressHashMap JR.null][_updateKeyAndValue JR.null][_streetAddress JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "getDefault" _e)))
            (jreturn JR.null)))])
            (set! _addressHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _updateKeyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _updateKeyAndValue jm_put_2 (StreetAddressData.jstatic_DEFAULT) (StreetAddressData.jstatic_DEFAULT))
            (JR.send _updateKeyAndValue jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
            (set! _addressHashMap (super jm_getRow_1 _updateKeyAndValue))
            (if (not (JR.null? _addressHashMap))
                (begin
                (set! _streetAddress (StreetAddress.jnew_1 _addressHashMap))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "getDefault")))
                (jreturn _streetAddress))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "No Default Address Found" this "getDefault")))
                (jreturn JR.null)))))))
    (define/public (jm_setDefault_1 _value)
    (let ([_updateKeyAndValue JR.null][_whereKeyAndValue JR.null][_streetAddress JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "setShippingAddress" _e)))))])
            (set! _updateKeyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _whereKeyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereKeyAndValue jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
            (set! _streetAddress (JR.send this jm_getDefault_0))
            (when (not (JR.null? _streetAddress))
                (begin
                (JR.send _updateKeyAndValue jm_put_2 (StreetAddressData.jstatic_DEFAULT) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
                (JR.send _whereKeyAndValue jm_put_2 (StreetAddressData.jstatic_ID) (JR.send _streetAddress jm_getId_0))
                (super jm_updateWhere_2 _whereKeyAndValue _updateKeyAndValue)))
            (JR.send _whereKeyAndValue jm_put_2 (StreetAddressData.jstatic_ID) _value)
            (JR.send _updateKeyAndValue jm_put_2 (StreetAddressData.jstatic_DEFAULT) (StreetAddressData.jstatic_DEFAULT))
            (super jm_updateWhere_2 _whereKeyAndValue _updateKeyAndValue)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "setDefault")))))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_createTableStatement_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.send this jm_getTableName_0)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this))) jm_append_1 (StreetAddressData.jstatic_ID)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_USERNAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (StreetAddressData.jstatic_DEFAULT)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (StreetAddressData.jstatic_NAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (StreetAddressData.jstatic_STREET)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (StreetAddressData.jstatic_CITY)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (StreetAddressData.jstatic_STATE)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (StreetAddressData.jstatic_CODE)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (StreetAddressData.jstatic_COUNTRY)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (StreetAddressData.jstatic_ID)) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/public (jm_drop_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (StreetAddressesEntity.jclassValue) StreetAddressesEntity%)
(JR.registerType "StreetAddressesEntity" StreetAddressesEntity%)

(JR.registerClass! StreetAddressesEntity% AbSqlBean% #f)

(define (StreetAddressesEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void))))
(define (StreetAddressesEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new StreetAddressesEntity% [jclass "StreetAddressesEntity"]))
  (StreetAddressesEntity.jinit_0 this)
  this)

(define (StreetAddressesEntity.jinit_1 this _userName)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_userName this _userName))))
(define (StreetAddressesEntity.jnew_1 _userName)
  (JR.clinitChain AbSqlBean%)
  (define this (new StreetAddressesEntity% [jclass "StreetAddressesEntity"]))
  (StreetAddressesEntity.jinit_1 this _userName)
  this)



