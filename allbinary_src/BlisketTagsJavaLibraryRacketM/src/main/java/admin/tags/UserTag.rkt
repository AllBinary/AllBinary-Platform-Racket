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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "./TableTag.rkt")
(lazy-require ["../../admin/taghelpers/UserHelperFactory.rkt" (UserHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/user/role/UserRoleData.rkt" (UserRoleData.jstatic_NAME)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define UserTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.UserTag")
    (field [f_role JR.null])
    (field [f_enable JR.null])
    (define/public (jm_setRole_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_role this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (UserRoleData.jstatic_NAME) (JR.get-field f_role this)))))
    (define/public (jm_setEnable_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_enable this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0)) (JR.get-field f_enable this)))))
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TableTag.jstatic_SKIP_BODY))))])
            (when (JR.send this jm_isEnabled_0)
                (begin
                (jreturn (super jm_doStartTag_0))))
            (jreturn (TableTag.jstatic_SKIP_BODY))))))))
(define (UserTag.jclassValue) UserTag%)
(JR.registerType "UserTag" UserTag%)

(JR.registerClass! UserTag% TableTag% #f)

(define (UserTag.jinit_0 this)
  (TableTag.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (UserHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (UserHelperFactory.jnew_0)))))
(define (UserTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new UserTag% [jclass "UserTag"]))
  (UserTag.jinit_0 this)
  this)



