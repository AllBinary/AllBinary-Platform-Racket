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
(lazy-require ["./UserEmailEventsConfigurationData.rkt" (UserEmailEventsConfigurationData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define UserEmailEventsConfigurationMapping%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping")
    (field [f_userEmailEventsConfigurationInterface JR.null])
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (jreturn _hashMap))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (UserEmailEventsConfigurationData.jstatic_NAME)))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (jreturn _vector))))))
(define (UserEmailEventsConfigurationMapping.jclassValue) UserEmailEventsConfigurationMapping%)
(JR.registerType "UserEmailEventsConfigurationMapping" UserEmailEventsConfigurationMapping%)

(define (UserEmailEventsConfigurationMapping.jinit_1 this _userEmailEventsConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailEventsConfigurationInterface this _userEmailEventsConfigurationInterface))))
(define (UserEmailEventsConfigurationMapping.jnew_1 _userEmailEventsConfigurationInterface)
  (define this (new UserEmailEventsConfigurationMapping% [jclass "UserEmailEventsConfigurationMapping"]))
  (UserEmailEventsConfigurationMapping.jinit_1 this _userEmailEventsConfigurationInterface)
  this)



