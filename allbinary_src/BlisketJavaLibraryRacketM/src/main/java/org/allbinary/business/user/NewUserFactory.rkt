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
  "../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../org/allbinary/business/user/modules/User.rkt" (User.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/user/role/UserRoleData.rkt" (UserRoleData.jstatic_NAME)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["./CreateUserFactory.rkt" (CreateUserFactory.jm_getInstance_1)])
(provide (all-defined-out))

(define NewUserFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.NewUserFactory")))
(define (NewUserFactory.jclassValue) NewUserFactory%)
(JR.registerType "NewUserFactory" NewUserFactory%)

(define (NewUserFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NewUserFactory.jnew_0)
  (define this (new NewUserFactory% [jclass "NewUserFactory"]))
  (NewUserFactory.jinit_0 this)
  this)

(define (NewUserFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (User.jnew_0)))))

(define (NewUserFactory.jm_getInstance_1 _transformInfoInterface)
    (let ([_httpTransformInfoInterface JR.null][_httpServletRequest JR.null][_hashMap JR.null][_role JR.null])
      (let/ec jreturn
        (set! _httpTransformInfoInterface _transformInfoInterface)
        (set! _httpServletRequest (JR.send (JR.send _httpTransformInfoInterface jm_getPageContext_0) jm_getRequest_0))
        (set! _hashMap (JR.send (RequestParams.jnew_1 _httpServletRequest) jm_toHashMap_0))
        (set! _role (JR.send (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) jm_get_1 (JR.toString (UserRoleData.jstatic_NAME))))
        (JR.send _hashMap jm_put_2 (JR.toString (UserRoleData.jstatic_NAME)) _role)
        (jreturn (CreateUserFactory.jm_getInstance_1 _hashMap)))))

(define (NewUserFactory.jm_getInstance_2 _httpServletRequest _propertiesHashMap)
    (let ([_requestHashMap JR.null][_roleString JR.null])
      (let/ec jreturn
        (if (not (JR.null? _propertiesHashMap))
            (begin
            (set! _requestHashMap (JR.send (RequestParams.jnew_1 _httpServletRequest) jm_toHashMap_0))
            (set! _roleString (JR.send _propertiesHashMap jm_get_1 (JR.toString (UserRoleData.jstatic_NAME))))
            (JR.send _requestHashMap jm_put_2 (JR.toString (UserRoleData.jstatic_NAME)) _roleString)
            (jreturn (CreateUserFactory.jm_getInstance_1 _requestHashMap)))
            (begin
            (raise (JR.newException "Exception" "Null HashMap")))))))



