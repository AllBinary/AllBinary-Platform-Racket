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
;; package org.allbinary.business.user.modules

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/Calendar.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/business/user/UserInterface.rkt"
  "../../../../../java/lang/Long.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_PASSWORD UserData.jstatic_SECRET UserData.jstatic_MAXLEN UserData.jstatic_USERNAME UserData.jstatic_PREFIXNAME UserData.jstatic_FIRSTNAME UserData.jstatic_LASTNAME UserData.jstatic_MIDDLENAME UserData.jstatic_SUFFIXNAME UserData.jstatic_COMPANY UserData.jstatic_POSITIONATCOMPANY UserData.jstatic_MAINEMAIL UserData.jstatic_SECONDARYEMAIL UserData.jstatic_HOMEPHONE UserData.jstatic_CELLPHONE UserData.jstatic_WORKPHONE UserData.jstatic_OTHERCONTACT UserData.jstatic_ELECTRONICDEVICE UserData.jstatic_FAX UserData.jstatic_CONFIGURATION UserData.jstatic_PERMISSIONS)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/configuration/UserConfigurationDomDocumentMapping.rkt" (UserConfigurationDomDocumentMapping.jnew_1)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/configuration/UserConfigurationInterfaceFactory.rkt" (UserConfigurationInterfaceFactory.jm_getInstance_0 UserConfigurationInterfaceFactory.jm_getInstance_1)])
(lazy-require ["../../../../../org/allbinary/business/user/password/Password.rkt" (Password.jnew_1)])
(lazy-require ["../../../../../org/allbinary/business/user/role/UserRoleB.rkt" (UserRoleB.jm_getRole_1)])
(lazy-require ["../../../../../org/allbinary/business/user/role/UserRoleData.rkt" (UserRoleData.jstatic_NAME)])
(lazy-require ["../../../../../org/allbinary/business/user/username/UserName.rkt" (UserName.jnew_1 UserName.jm_getInstance_0 UserName.jm_getValidationInfo_1)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/communication/http/request/session/WeblisketSessionData.rkt" (WeblisketSessionData.jstatic_REMOVABLEUSERNAME WeblisketSessionData.jstatic_REMOVABLEPASSWORD)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/business/user/UserInterface.rkt"))

(define User%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.User")
    (field [f_logUtil JR.null])
    (field [f_userName JR.null])
    (field [f_prefixName JR.null])
    (field [f_firstName JR.null])
    (field [f_lastName JR.null])
    (field [f_middleName JR.null])
    (field [f_suffixName JR.null])
    (field [f_company JR.null])
    (field [f_positionAtCompany JR.null])
    (field [f_mainEmail JR.null])
    (field [f_secondaryEmail JR.null])
    (field [f_homePhone JR.null])
    (field [f_cellPhone JR.null])
    (field [f_workPhone JR.null])
    (field [f_otherContact JR.null])
    (field [f_electronicDevice JR.null])
    (field [f_fax JR.null])
    (field [f_role JR.null])
    (field [f_encryption JR.null])
    (field [f_secret JR.null])
    (field [f_password JR.null])
    (field [f_enable JR.null])
    (field [f_permissions JR.null])
    (field [f_userConfigurationInterface JR.null])
    (define/public (jm_getFormData_1 _userHashMap)
    (let ([_stringUtil JR.null][_passwordString JR.null][_stringValidationUtil JR.null][_encryption JR.null][_secret JR.null])
      (let/ec jreturn
        (JR.set-field! f_userName this (JR.send (UserName.jnew_1 _userHashMap) jm_get_0))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _passwordString (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_PASSWORD))))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (and (JR.send _stringValidationUtil jm_isEmpty_1 (JR.get-field f_userName this)) (JR.send _stringValidationUtil jm_isEmpty_1 _passwordString))
            (begin
            (JR.set-field! f_userName this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (WeblisketSessionData.jstatic_REMOVABLEUSERNAME))))
            (set! _passwordString (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (WeblisketSessionData.jstatic_REMOVABLEPASSWORD))))))
        (set! _encryption (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (JR.get-field f_ENCRYPTION (EntryData.jm_getInstance_0)))))
        (set! _secret (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_SECRET))))
        (JR.set-field! f_password this (Password.jnew_1 _passwordString))
        (JR.set-field! f_prefixName this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_PREFIXNAME))))
        (JR.set-field! f_firstName this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_FIRSTNAME))))
        (JR.set-field! f_lastName this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_LASTNAME))))
        (JR.set-field! f_middleName this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_MIDDLENAME))))
        (JR.set-field! f_suffixName this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_SUFFIXNAME))))
        (JR.set-field! f_company this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_COMPANY))))
        (JR.set-field! f_positionAtCompany this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_POSITIONATCOMPANY))))
        (JR.set-field! f_mainEmail this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_MAINEMAIL))))
        (JR.set-field! f_secondaryEmail this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_SECONDARYEMAIL))))
        (JR.set-field! f_homePhone this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_HOMEPHONE))))
        (JR.set-field! f_cellPhone this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_CELLPHONE))))
        (JR.set-field! f_workPhone this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_WORKPHONE))))
        (JR.set-field! f_otherContact this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_OTHERCONTACT))))
        (JR.set-field! f_electronicDevice this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_ELECTRONICDEVICE))))
        (JR.set-field! f_fax this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_FAX))))
        (JR.set-field! f_role this (UserRoleB.jm_getRole_1 (JR.send _userHashMap jm_get_1 (JR.toString (UserRoleData.jstatic_NAME)))))
        (JR.set-field! f_permissions this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (UserData.jstatic_PERMISSIONS))))
        (if (and (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.get-field f_permissions this))) (eq? (JR.compareTo (JR.get-field f_permissions this) (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) 0))
            (begin
            (JR.set-field! f_permissions this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))))
            (when (JR.null? (JR.get-field f_permissions this))
            (begin
            (JR.set-field! f_permissions this "No Permissions"))))
        (JR.set-field! f_enable this (JR.send _stringUtil jm_getNonNull_1 (JR.send _userHashMap jm_get_1 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0))))))))
    (define/public (jm_isValid_0)
    (let ([_valid JR.null][_stringValidationUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VALIDATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID _commonStrings) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (when (not (JR.valueCall (JR.send (UserName.jm_getInstance_0) jm_isValid_1 (JR.get-field f_userName this)) 'jm_booleanValue_0))
                (begin
                (set! _valid #f)))
            (when (not (JR.valueCall (JR.send (JR.get-field f_password this) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (set! _valid #f)))
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_firstName this) 1 (UserData.jstatic_MAXLEN)))
                (begin
                (set! _valid #f)))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_lastName this) 1 (UserData.jstatic_MAXLEN)))
                (begin
                (set! _valid #f)))
            (when (or (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_mainEmail this) 1 (UserData.jstatic_MAXLEN))) (= (JR.indexOf (JR.get-field f_mainEmail this) "@") (JR.i32 (- 1))))
                (begin
                (set! _valid #f)))
            (jreturn _valid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringValidationUtil JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (UserName.jm_getValidationInfo_1 (JR.get-field f_userName this)))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_password this) jm_getValidationInfo_0))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_firstName this) 1 (UserData.jstatic_MAXLEN)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Please enter a valid First Name.<br />")))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_lastName this) 1 (UserData.jstatic_MAXLEN)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Please enter a valid Last Name.<br />")))
            (when (or (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_mainEmail this) 1 (UserData.jstatic_MAXLEN))) (= (JR.indexOf (JR.get-field f_mainEmail this) "@") (JR.i32 (- 1))))
                (begin
                (JR.send _stringBuffer jm_append_1 "Please enter a valid email address.<br />")))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_setUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userName this _value))))
    (define/public (jm_setPrefixName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_prefixName this _value))))
    (define/public (jm_setFirstName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_firstName this _value))))
    (define/public (jm_setLastName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lastName this _value))))
    (define/public (jm_setMiddleName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_middleName this _value))))
    (define/public (jm_setSuffixName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_suffixName this _value))))
    (define/public (jm_setCompany_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_company this _value))))
    (define/public (jm_setPositionAtCompany_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_positionAtCompany this _value))))
    (define/public (jm_setMainEmail_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mainEmail this _value))))
    (define/public (jm_setSecondaryEmail_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_secondaryEmail this _value))))
    (define/public (jm_setHomePhone_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_homePhone this _value))))
    (define/public (jm_setCellPhone_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cellPhone this _value))))
    (define/public (jm_setWorkPhone_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_workPhone this _value))))
    (define/public (jm_setOtherContact_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_otherContact this _value))))
    (define/public (jm_setElectronicContact_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_electronicDevice this _value))))
    (define/public (jm_setFax_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fax this _value))))
    (define/public (jm_setRole_1 _role)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_role this _role))))
    (define/public (jm_setPermissions_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_permissions this _value))))
    (define/public (jm_setEncryption_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_encryption this _value))))
    (define/public (jm_setSecret_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_secret this _value))))
    (define/public (jm_setPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_password this) jm_set_1 _value))))
    (define/public (jm_enable_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setEnable_1 "Yes"))))
    (define/public (jm_disable_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setEnable_1 "No"))))
    (define/public (jm_setEnable_1 _enable)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_enable this _enable))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_getPrefixName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_prefixName this)))))
    (define/public (jm_getFirstName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_firstName this)))))
    (define/public (jm_getLastName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastName this)))))
    (define/public (jm_getMiddleName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_middleName this)))))
    (define/public (jm_getSuffixName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_suffixName this)))))
    (define/public (jm_getCompany_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_company this)))))
    (define/public (jm_getPositionAtCompany_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_positionAtCompany this)))))
    (define/public (jm_getMainEmail_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mainEmail this)))))
    (define/public (jm_getSecondaryEmail_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_secondaryEmail this)))))
    (define/public (jm_getHomePhone_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_homePhone this)))))
    (define/public (jm_getCellPhone_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellPhone this)))))
    (define/public (jm_getWorkPhone_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_workPhone this)))))
    (define/public (jm_getOtherContact_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_otherContact this)))))
    (define/public (jm_getElectronicContact_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_electronicDevice this)))))
    (define/public (jm_getFax_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_fax this)))))
    (define/public (jm_getRole_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_role this)))))
    (define/public (jm_getPermissions_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_permissions this)))))
    (define/public (jm_getEncryption_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_encryption this)))))
    (define/public (jm_getSecret_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_secret this)))))
    (define/public (jm_getPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_password this) jm_get_0)))))
    (define/public (jm_toVector_0)
    (let ([_values JR.null][_userConfigurationDomDocumentMapping JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _values (BasicArrayListD.jnew_0))
        (JR.send _values jm_add_1 (JR.get-field f_userName this))
        (JR.send _values jm_add_1 (JR.get-field f_prefixName this))
        (JR.send _values jm_add_1 (JR.get-field f_firstName this))
        (JR.send _values jm_add_1 (JR.get-field f_lastName this))
        (JR.send _values jm_add_1 (JR.get-field f_middleName this))
        (JR.send _values jm_add_1 (JR.get-field f_suffixName this))
        (JR.send _values jm_add_1 (JR.get-field f_company this))
        (JR.send _values jm_add_1 (JR.get-field f_positionAtCompany this))
        (JR.send _values jm_add_1 (JR.get-field f_mainEmail this))
        (JR.send _values jm_add_1 (JR.get-field f_secondaryEmail this))
        (JR.send _values jm_add_1 (JR.get-field f_homePhone this))
        (JR.send _values jm_add_1 (JR.get-field f_cellPhone this))
        (JR.send _values jm_add_1 (JR.get-field f_workPhone this))
        (JR.send _values jm_add_1 (JR.get-field f_otherContact this))
        (JR.send _values jm_add_1 (JR.get-field f_electronicDevice this))
        (JR.send _values jm_add_1 (JR.get-field f_fax this))
        (JR.send _values jm_add_1 (JR.send (JR.send this jm_getRole_0) jm_toString_0))
        (set! _userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping.jnew_1 (JR.send this jm_getUserConfigurationInterface_0)))
        (JR.send _values jm_add_1 (JR.send _userConfigurationDomDocumentMapping jm_toDomDocumentString_0))
        (JR.send _values jm_add_1 (JR.get-field f_permissions this))
        (JR.send _values jm_addAllList_1 (JR.send (JR.get-field f_password this) jm_toVector_1 (JR.get-field f_secret this)))
        (JR.send _values jm_add_1 (JR.get-field f_enable this))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _values jm_add_1 _time)
        (JR.send _values jm_add_1 _time)
        (jreturn _values))))
    (define/public (jm_toHashMap_0)
    (let ([_values JR.null][_userConfigurationDomDocumentMapping JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _values (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _values jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
        (JR.send _values jm_put_2 (UserData.jstatic_PREFIXNAME) (JR.get-field f_prefixName this))
        (JR.send _values jm_put_2 (UserData.jstatic_FIRSTNAME) (JR.get-field f_firstName this))
        (JR.send _values jm_put_2 (UserData.jstatic_LASTNAME) (JR.get-field f_lastName this))
        (JR.send _values jm_put_2 (UserData.jstatic_MIDDLENAME) (JR.get-field f_middleName this))
        (JR.send _values jm_put_2 (UserData.jstatic_SUFFIXNAME) (JR.get-field f_suffixName this))
        (JR.send _values jm_put_2 (UserData.jstatic_COMPANY) (JR.get-field f_company this))
        (JR.send _values jm_put_2 (UserData.jstatic_POSITIONATCOMPANY) (JR.get-field f_positionAtCompany this))
        (JR.send _values jm_put_2 (UserData.jstatic_MAINEMAIL) (JR.get-field f_mainEmail this))
        (JR.send _values jm_put_2 (UserData.jstatic_SECONDARYEMAIL) (JR.get-field f_secondaryEmail this))
        (JR.send _values jm_put_2 (UserData.jstatic_HOMEPHONE) (JR.get-field f_homePhone this))
        (JR.send _values jm_put_2 (UserData.jstatic_CELLPHONE) (JR.get-field f_cellPhone this))
        (JR.send _values jm_put_2 (UserData.jstatic_WORKPHONE) (JR.get-field f_workPhone this))
        (JR.send _values jm_put_2 (UserData.jstatic_OTHERCONTACT) (JR.get-field f_otherContact this))
        (JR.send _values jm_put_2 (UserData.jstatic_ELECTRONICDEVICE) (JR.get-field f_electronicDevice this))
        (JR.send _values jm_put_2 (UserData.jstatic_FAX) (JR.get-field f_fax this))
        (when (not (JR.null? (JR.send this jm_getRole_0)))
            (begin
            (JR.send _values jm_put_2 (JR.toString (UserRoleData.jstatic_NAME)) (JR.send (JR.send this jm_getRole_0) jm_toString_0))))
        (set! _userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping.jnew_1 (JR.send this jm_getUserConfigurationInterface_0)))
        (JR.send _values jm_put_2 (UserData.jstatic_CONFIGURATION) (JR.send _userConfigurationDomDocumentMapping jm_toDomDocumentString_0))
        (JR.send _values jm_put_2 (UserData.jstatic_PERMISSIONS) (JR.get-field f_permissions this))
        (JR.send _values jm_putAll_1 (JR.send (JR.get-field f_password this) jm_toHashMap_1 (JR.get-field f_secret this)))
        (JR.send _values jm_put_2 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0)) (JR.get-field f_enable this))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _values jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _time)
        (jreturn _values))))
    (define/public (jm_toPasswordHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_password this) jm_toHashMap_1 (JR.get-field f_secret this))))))
    (define/public (jm_validateSession_1 _weblisketSession)
    (let ()
      (let/ec jreturn
        (JR.send _weblisketSession jm_setAuthenticated_0)
        (JR.send _weblisketSession jm_setRole_1 (JR.send this jm_getRole_0))
        (JR.send _weblisketSession jm_setUserName_1 (JR.send this jm_getUserName_0)))))
    (define/public (jm_updateSession_1 _weblisketSession)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isSessionValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getUserConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userConfigurationInterface this)))))
    (define/public (jm_setUserConfigurationInterface_1 _userConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userConfigurationInterface this _userConfigurationInterface))))))
(define (User.jclassValue) User%)
(JR.registerType "User" User%)

(define (User.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userConfigurationInterface this (UserConfigurationInterfaceFactory.jm_getInstance_0))
        (JR.set-field! f_password this (Password.jnew_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
(define (User.jnew_0)
  (define this (new User% [jclass "User"]))
  (User.jinit_0 this)
  this)

(define (User.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HttpServletRequest"))
         ((lambda (_request)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_getFormData_1 (JR.send (RequestParams.jnew_1 _request) jm_toHashMap_0))
        (JR.set-field! f_userConfigurationInterface this (UserConfigurationInterfaceFactory.jm_getInstance_1 (JR.send this jm_getRole_0)))))) jp1)]
        [else
         ((lambda (_userHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_getFormData_1 _userHashMap)
        (JR.set-field! f_userConfigurationInterface this (UserConfigurationInterfaceFactory.jm_getInstance_1 (JR.send this jm_getRole_0)))))) jp1)]))

(define (User.jnew_1 jp1)
  (define this (new User% [jclass "User"]))
  (User.jinit_1 this jp1)
  this)



