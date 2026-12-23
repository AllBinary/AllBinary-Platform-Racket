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
;; package org.allbinary.business.user

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"
  "../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))

(define UserInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.UserInterface")
    (define/public (jm_setUserName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setUserName")))
    (define/public (jm_setPrefixName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPrefixName")))
    (define/public (jm_setFirstName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setFirstName")))
    (define/public (jm_setLastName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setLastName")))
    (define/public (jm_setMiddleName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setMiddleName")))
    (define/public (jm_setSuffixName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setSuffixName")))
    (define/public (jm_setCompany_1 _value)
      (raise (JR.newException "AbstractMethodError" "setCompany")))
    (define/public (jm_setPositionAtCompany_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPositionAtCompany")))
    (define/public (jm_setMainEmail_1 _value)
      (raise (JR.newException "AbstractMethodError" "setMainEmail")))
    (define/public (jm_setSecondaryEmail_1 _value)
      (raise (JR.newException "AbstractMethodError" "setSecondaryEmail")))
    (define/public (jm_setHomePhone_1 _value)
      (raise (JR.newException "AbstractMethodError" "setHomePhone")))
    (define/public (jm_setCellPhone_1 _value)
      (raise (JR.newException "AbstractMethodError" "setCellPhone")))
    (define/public (jm_setWorkPhone_1 _value)
      (raise (JR.newException "AbstractMethodError" "setWorkPhone")))
    (define/public (jm_setOtherContact_1 _value)
      (raise (JR.newException "AbstractMethodError" "setOtherContact")))
    (define/public (jm_setElectronicContact_1 _value)
      (raise (JR.newException "AbstractMethodError" "setElectronicContact")))
    (define/public (jm_setFax_1 _value)
      (raise (JR.newException "AbstractMethodError" "setFax")))
    (define/public (jm_setRole_1 _aRole)
      (raise (JR.newException "AbstractMethodError" "setRole")))
    (define/public (jm_setEncryption_1 _value)
      (raise (JR.newException "AbstractMethodError" "setEncryption")))
    (define/public (jm_setSecret_1 _value)
      (raise (JR.newException "AbstractMethodError" "setSecret")))
    (define/public (jm_setPassword_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPassword")))
    (define/public (jm_setPermissions_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPermissions")))
    (define/public (jm_enable_0)
      (raise (JR.newException "AbstractMethodError" "enable")))
    (define/public (jm_setEnable_1 _enable)
      (raise (JR.newException "AbstractMethodError" "setEnable")))
    (define/public (jm_getUserName_0)
      (raise (JR.newException "AbstractMethodError" "getUserName")))
    (define/public (jm_getPrefixName_0)
      (raise (JR.newException "AbstractMethodError" "getPrefixName")))
    (define/public (jm_getFirstName_0)
      (raise (JR.newException "AbstractMethodError" "getFirstName")))
    (define/public (jm_getLastName_0)
      (raise (JR.newException "AbstractMethodError" "getLastName")))
    (define/public (jm_getMiddleName_0)
      (raise (JR.newException "AbstractMethodError" "getMiddleName")))
    (define/public (jm_getSuffixName_0)
      (raise (JR.newException "AbstractMethodError" "getSuffixName")))
    (define/public (jm_getCompany_0)
      (raise (JR.newException "AbstractMethodError" "getCompany")))
    (define/public (jm_getPositionAtCompany_0)
      (raise (JR.newException "AbstractMethodError" "getPositionAtCompany")))
    (define/public (jm_getMainEmail_0)
      (raise (JR.newException "AbstractMethodError" "getMainEmail")))
    (define/public (jm_getSecondaryEmail_0)
      (raise (JR.newException "AbstractMethodError" "getSecondaryEmail")))
    (define/public (jm_getHomePhone_0)
      (raise (JR.newException "AbstractMethodError" "getHomePhone")))
    (define/public (jm_getCellPhone_0)
      (raise (JR.newException "AbstractMethodError" "getCellPhone")))
    (define/public (jm_getWorkPhone_0)
      (raise (JR.newException "AbstractMethodError" "getWorkPhone")))
    (define/public (jm_getOtherContact_0)
      (raise (JR.newException "AbstractMethodError" "getOtherContact")))
    (define/public (jm_getElectronicContact_0)
      (raise (JR.newException "AbstractMethodError" "getElectronicContact")))
    (define/public (jm_getFax_0)
      (raise (JR.newException "AbstractMethodError" "getFax")))
    (define/public (jm_getRole_0)
      (raise (JR.newException "AbstractMethodError" "getRole")))
    (define/public (jm_getEncryption_0)
      (raise (JR.newException "AbstractMethodError" "getEncryption")))
    (define/public (jm_getSecret_0)
      (raise (JR.newException "AbstractMethodError" "getSecret")))
    (define/public (jm_getPassword_0)
      (raise (JR.newException "AbstractMethodError" "getPassword")))
    (define/public (jm_getPermissions_0)
      (raise (JR.newException "AbstractMethodError" "getPermissions")))
    (define/public (jm_getUserConfigurationInterface_0)
      (raise (JR.newException "AbstractMethodError" "getUserConfigurationInterface")))
    (define/public (jm_setUserConfigurationInterface_1 _userConfigurationInterface)
      (raise (JR.newException "AbstractMethodError" "setUserConfigurationInterface")))
    (define/public (jm_toPasswordHashMap_0)
      (raise (JR.newException "AbstractMethodError" "toPasswordHashMap")))
    (define/public (jm_validateSession_1 _weblisketSession)
      (raise (JR.newException "AbstractMethodError" "validateSession")))
    (define/public (jm_updateSession_1 _weblisketSession)
      (raise (JR.newException "AbstractMethodError" "updateSession")))
    (define/public (jm_isSessionValid_0)
      (raise (JR.newException "AbstractMethodError" "isSessionValid")))))
(define (UserInterface.jclassValue) UserInterface%)
(JR.registerType "UserInterface" UserInterface%)

(define (UserInterface.jinit_0 this)
  (void))
(define (UserInterface.jnew_0)
  (define this (new UserInterface% [jclass "UserInterface"]))
  (UserInterface.jinit_0 this)
  this)



