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
;; package org.allbinary.data.tables.user

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./UserEntityInterface.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/CreateUserFactory.rkt" (CreateUserFactory.jm_getInstance_1)])
(lazy-require ["../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_PREFIXNAME UserData.jstatic_FIRSTNAME UserData.jstatic_LASTNAME UserData.jstatic_MIDDLENAME UserData.jstatic_SUFFIXNAME UserData.jstatic_COMPANY UserData.jstatic_POSITIONATCOMPANY UserData.jstatic_MAINEMAIL UserData.jstatic_SECONDARYEMAIL UserData.jstatic_HOMEPHONE UserData.jstatic_CELLPHONE UserData.jstatic_WORKPHONE UserData.jstatic_OTHERCONTACT UserData.jstatic_ELECTRONICDEVICE UserData.jstatic_FAX UserData.jstatic_CONFIGURATION UserData.jstatic_PERMISSIONS UserData.jstatic_SECRET UserData.jstatic_PASSWORD UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/User.rkt" (User.jnew_1)])
(lazy-require ["../../../../../org/allbinary/business/user/role/UserRoleData.rkt" (UserRoleData.jstatic_NAME)])
(lazy-require ["../../../../../org/allbinary/business/user/role/UserRoleFactory.rkt" (UserRoleFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_LOGINFAILED GLOBALS2.jstatic_LOGINSUCCESS)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/SuperCrypt.rkt" (SuperCrypt.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./UserEntityInterface.rkt"))

(define UserEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.UserEntity")
    (inherit/super jm_getRows_1 jm_getRow_1 jm_getField_3 jm_updateWhere_3 jm_createTable_1)
    (field [f_COMMAND_SUCCESS_FOR_USER JR.null])
    (field [f_PASSWORD_LABEL JR.null])
    (field [f_EQUALS JR.null])
    (field [f_COMMAND_SUCCESS_BUT_LOGIN_FAILED JR.null])
    (field [f_INVALID_PASSWORD_LABEL JR.null])
    (field [f_NOT_EQUAL JR.null])
    (field [f_END_QUOTES JR.null])
    (define/override (jm_insert_1 _values)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this) _e)))))])
            (super jm_insert_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this))))))))
    (define/public (jm_getAdministrators_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getUsersWithRole_1 (JR.get-field f_ADMINISTRATOR (UserRoleFactory.jm_getInstance_0)))))))
    (define/public (jm_getStoreManagers_1 _storeFrontInterface)
    (let ([_keysAndValues JR.null][_usersVector JR.null][_usersHashMapVector JR.null][_size JR.null][_userHashMap JR.null][_i JR.null])
      (let/ec jreturn
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _usersVector (BasicArrayListD.jnew_0))
        (JR.send _keysAndValues jm_put_2 (JR.toString (UserRoleData.jstatic_NAME)) (JR.toString (JR.get-field f_STOREMANAGER (UserRoleFactory.jm_getInstance_0))))
        (JR.send _keysAndValues jm_put_2 (UserData.jstatic_PERMISSIONS) (JR.send _storeFrontInterface jm_getName_0))
        (set! _usersHashMapVector (super jm_getRows_1 _keysAndValues))
        (set! _size (JR.send _usersHashMapVector jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _userHashMap (JR.send _usersHashMapVector jm_get_1 _i))
            (when (not (JR.null? _userHashMap))
                (begin
                (JR.send _usersVector jm_add_1 (User.jnew_1 _userHashMap)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _usersVector))))
    (define/public (jm_getCustomers_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getUsersWithRole_1 (JR.get-field f_CUSTOMER (UserRoleFactory.jm_getInstance_0)))))))
    (define/public (jm_getUsersWithRole_1 _userRole)
    (let ([_keysAndValues JR.null][_usersVector JR.null][_usersHashMapVector JR.null][_size JR.null][_userHashMap JR.null][_index JR.null])
      (let/ec jreturn
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _usersVector (BasicArrayListD.jnew_0))
        (JR.send _keysAndValues jm_put_2 (JR.toString (UserRoleData.jstatic_NAME)) (JR.send _userRole jm_toString_0))
        (set! _usersHashMapVector (super jm_getRows_1 _keysAndValues))
        (set! _size (JR.send _usersHashMapVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _userHashMap (JR.send _usersHashMapVector jm_get_1 _index))
            (when (not (JR.null? _userHashMap))
                (begin
                (JR.send _usersVector jm_add_1 (User.jnew_1 _userHashMap)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _usersVector))))
    (define/public (jm_getUsers_1 _storeFrontInterface)
    (let ([_keysAndValues JR.null][_usersVector JR.null][_usersHashMapVector JR.null][_size JR.null][_userHashMap JR.null][_index JR.null])
      (let/ec jreturn
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _usersVector (BasicArrayListD.jnew_0))
        (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.send _storeFrontInterface jm_getName_0))
        (set! _usersHashMapVector (super jm_getRows_1 _keysAndValues))
        (set! _size (JR.send _usersHashMapVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _userHashMap (JR.send _usersHashMapVector jm_get_1 _index))
            (when (not (JR.null? _userHashMap))
                (begin
                (JR.send _usersVector jm_add_1 (User.jnew_1 _userHashMap)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _usersVector))))
    (define/public (jm_getUser_1 _userName)
    (let ([_row JR.null][_userHashMap JR.null])
      (let/ec jreturn
        (set! _row (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _row jm_put_2 (UserData.jstatic_USERNAME) _userName)
        (set! _userHashMap (super jm_getRow_1 _row))
        (if (not (JR.null? _userHashMap))
            (begin
            (jreturn (CreateUserFactory.jm_getInstance_1 _userHashMap)))
            (begin
            (jreturn JR.null))))))
    (define/override (jm_deleteWhere_2 _key _value)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "deleteWhere" _e)))))])
            (super jm_deleteWhere_2 _key _value)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "deleteWhere")))))))
    (define/public (jm_login_2 _userName _password)
    (let ([_isUserNameAndPasswordCorrect JR.null][_result JR.null][_encryption JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "login" _e)))
            (jreturn "Error")))])
            (set! _isUserNameAndPasswordCorrect 0)
            (set! _result (super jm_getField_3 (UserData.jstatic_USERNAME) _userName (UserData.jstatic_PASSWORD)))
            (set! _encryption (super jm_getField_3 (UserData.jstatic_USERNAME) _userName (JR.get-field f_ENCRYPTION (EntryData.jm_getInstance_0))))
            (if (and (not (JR.null? _encryption)) (not (eq? (JR.compareTo _encryption (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))) 0)))
                (begin
                (set! _isUserNameAndPasswordCorrect (JR.compareTo _result (JR.send (SuperCrypt.jnew_1 (JR.i32 (JR.toIntegral _encryption))) jm_encrypt_1 _password))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Command Success but login failed for user: " _userName) " because user did not exist") this "login")))
                (jreturn (GLOBALS2.jstatic_LOGINFAILED))))
            (if (= _isUserNameAndPasswordCorrect 0)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMAND_SUCCESS_FOR_USER this))
                    (JR.send _stringBuffer jm_append_1 _userName)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_PASSWORD_LABEL this))
                    (JR.send _stringBuffer jm_append_1 _password)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUALS this))
                    (JR.send _stringBuffer jm_append_1 _result)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "login")))
                (jreturn (GLOBALS2.jstatic_LOGINSUCCESS)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMAND_SUCCESS_BUT_LOGIN_FAILED this))
                    (JR.send _stringBuffer jm_append_1 _userName)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_INVALID_PASSWORD_LABEL this))
                    (JR.send _stringBuffer jm_append_1 (JR.send (SuperCrypt.jnew_1 (JR.i32 (JR.toIntegral _encryption))) jm_encrypt_1 _password))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_NOT_EQUAL this))
                    (JR.send _stringBuffer jm_append_1 _result)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_END_QUOTES this))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "login")))
                (jreturn (GLOBALS2.jstatic_LOGINFAILED))))))))
    (define/public (jm_update_2 _userName _updatedValues)
    (let ()
      (let/ec jreturn
        (super jm_updateWhere_3 (UserData.jstatic_USERNAME) _userName _updatedValues))))
    (define/public (jm_dropTables_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))
    (define/public (jm_createTableStatement_0)
    (let ([_entryData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _entryData (EntryData.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_tableName this)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this))) jm_append_1 (UserData.jstatic_USERNAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_PREFIXNAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_FIRSTNAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_LASTNAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_MIDDLENAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_SUFFIXNAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_COMPANY)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_POSITIONATCOMPANY)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_MAINEMAIL)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_SECONDARYEMAIL)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_HOMEPHONE)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_CELLPHONE)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_WORKPHONE)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_OTHERCONTACT)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_ELECTRONICDEVICE)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_FAX)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (UserRoleData.jstatic_NAME))) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_CONFIGURATION)) jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_PERMISSIONS)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_ENCRYPTION _entryData)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_SECRET)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_PASSWORD)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_ENABLE _entryData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_TIMECREATED _entryData)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_LASTMODIFIED _entryData)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (UserData.jstatic_USERNAME)) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (UserEntity.jclassValue) UserEntity%)
(JR.registerType "UserEntity" UserEntity%)

(JR.registerClass! UserEntity% AbSqlBean% #f)

(define (UserEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "user")
    (set-field! f_COMMAND_SUCCESS_FOR_USER this "Command Success for user: ")
    (set-field! f_PASSWORD_LABEL this " Password: ")
    (set-field! f_EQUALS this "==")
    (set-field! f_COMMAND_SUCCESS_BUT_LOGIN_FAILED this "Command Success but login failed for user: ")
    (set-field! f_INVALID_PASSWORD_LABEL this " Password: \n\"")
    (set-field! f_NOT_EQUAL this "\"!=\"")
    (set-field! f_END_QUOTES this (JR.get-field f_QUOTE (CommonSeps.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (UserEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new UserEntity% [jclass "UserEntity"]))
  (UserEntity.jinit_0 this)
  this)



