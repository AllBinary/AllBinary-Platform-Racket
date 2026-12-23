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
;; package org.allbinary.business.user.modules.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define UserConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.configuration.UserConfigurationInterface")
    (define/public (jm_getUserEmailConfigurationInterface_0)
      (raise (JR.newException "AbstractMethodError" "getUserEmailConfigurationInterface")))
    (define/public (jm_setUserEmailConfigurationInterface_1 _userEmailConfigurationInterface)
      (raise (JR.newException "AbstractMethodError" "setUserEmailConfigurationInterface")))
    (define/public (jm_getTimeCreated_0)
      (raise (JR.newException "AbstractMethodError" "getTimeCreated")))
    (define/public (jm_getTimeLastModified_0)
      (raise (JR.newException "AbstractMethodError" "getTimeLastModified")))
    (define/public (jm_setTimeCreated_1 _timeCreated)
      (raise (JR.newException "AbstractMethodError" "setTimeCreated")))
    (define/public (jm_setTimeLastModified_1 _timeLastModified)
      (raise (JR.newException "AbstractMethodError" "setTimeLastModified")))))
(define (UserConfigurationInterface.jclassValue) UserConfigurationInterface%)
(JR.registerType "UserConfigurationInterface" UserConfigurationInterface%)

(define (UserConfigurationInterface.jinit_0 this)
  (void))
(define (UserConfigurationInterface.jnew_0)
  (define this (new UserConfigurationInterface% [jclass "UserConfigurationInterface"]))
  (UserConfigurationInterface.jinit_0 this)
  this)



