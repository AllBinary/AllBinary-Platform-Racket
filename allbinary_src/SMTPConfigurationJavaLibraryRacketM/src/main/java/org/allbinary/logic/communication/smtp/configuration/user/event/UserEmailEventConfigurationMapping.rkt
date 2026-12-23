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
;; package org.allbinary.logic.communication.smtp.configuration.user.event

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./UserEmailEventConfigurationData.rkt" (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH UserEmailEventConfigurationData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define UserEmailEventConfigurationMapping%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping")
    (field [f_userEmailEventConfigurationInterface JR.null])
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (UserEmailEventConfigurationData.jstatic_NAME) (JR.send (JR.get-field f_userEmailEventConfigurationInterface this) jm_getName_0))
        (JR.send _hashMap jm_put_2 (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH) (JR.send (JR.get-field f_userEmailEventConfigurationInterface this) jm_getEventListenerClassPath_0))
        (jreturn _hashMap))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (UserEmailEventConfigurationData.jstatic_NAME)))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.send (JR.get-field f_userEmailEventConfigurationInterface this) jm_getName_0))
        (JR.send _vector jm_add_1 (JR.send (JR.get-field f_userEmailEventConfigurationInterface this) jm_getEventListenerClassPath_0))
        (jreturn _vector))))))
(define (UserEmailEventConfigurationMapping.jclassValue) UserEmailEventConfigurationMapping%)
(JR.registerType "UserEmailEventConfigurationMapping" UserEmailEventConfigurationMapping%)

(define (UserEmailEventConfigurationMapping.jinit_1 this _userEmailEventConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailEventConfigurationInterface this _userEmailEventConfigurationInterface))))
(define (UserEmailEventConfigurationMapping.jnew_1 _userEmailEventConfigurationInterface)
  (define this (new UserEmailEventConfigurationMapping% [jclass "UserEmailEventConfigurationMapping"]))
  (UserEmailEventConfigurationMapping.jinit_1 this _userEmailEventConfigurationInterface)
  this)



