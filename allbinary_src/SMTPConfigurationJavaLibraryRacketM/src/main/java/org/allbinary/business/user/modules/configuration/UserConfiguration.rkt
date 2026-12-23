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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "./UserConfigurationInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/time/created/TimeCreated.rkt" (TimeCreated.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/business/time/modified/TimeLastModified.rkt" (TimeLastModified.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfiguration.rkt" (UserEmailConfiguration.jnew_0 UserEmailConfiguration.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./UserConfigurationInterface.rkt"))

(define UserConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.configuration.UserConfiguration")
    (field [f_userEmailConfigurationInterface JR.null])
    (field [f_timeCreated JR.null])
    (field [f_timeLastModified JR.null])
    (define/public (jm_getUserEmailConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userEmailConfigurationInterface this)))))
    (define/public (jm_setUserEmailConfigurationInterface_1 _userEmailConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailConfigurationInterface this _userEmailConfigurationInterface))))
    (define/public (jm_getTimeCreated_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeCreated this)))))
    (define/public (jm_getTimeLastModified_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeLastModified this)))))
    (define/public (jm_setTimeCreated_1 _timeCreated)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeCreated this _timeCreated))))
    (define/public (jm_setTimeLastModified_1 _timeLastModified)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeLastModified this _timeLastModified))))))
(define (UserConfiguration.jclassValue) UserConfiguration%)
(JR.registerType "UserConfiguration" UserConfiguration%)

(define (UserConfiguration.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailConfigurationInterface this (UserEmailConfiguration.jnew_0))
        (JR.set-field! f_timeCreated this (TimeCreated.jnew_1 0))
        (JR.set-field! f_timeLastModified this (TimeLastModified.jnew_1 0)))))
(define (UserConfiguration.jnew_0)
  (define this (new UserConfiguration% [jclass "UserConfiguration"]))
  (UserConfiguration.jinit_0 this)
  this)

(define (UserConfiguration.jinit_1 this _hashMap)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailConfigurationInterface this (UserEmailConfiguration.jnew_1 _hashMap))
        (JR.set-field! f_timeCreated this (TimeCreated.jnew_1 (JR.send _hashMap jm_get_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)))))
        (JR.set-field! f_timeLastModified this (TimeLastModified.jnew_1 (JR.send _hashMap jm_get_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0))))))))
(define (UserConfiguration.jnew_1 _hashMap)
  (define this (new UserConfiguration% [jclass "UserConfiguration"]))
  (UserConfiguration.jinit_1 this _hashMap)
  this)



