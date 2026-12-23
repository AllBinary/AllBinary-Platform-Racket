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
;; package org.allbinary.logic.communication.smtp.event.handler.factory

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/smtp/event/handler/EmailEventHandlerUtil.rkt" (EmailEventHandlerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define StoreAdminUserEmailEventHandlerSingletons%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_userEmailEventHandlerHashMap JR.null])
    (define/public (jm_getInstance_3 _userEmailEventNameData _abeClientInformation _storeFrontInterface)
    (let ([_userEmailEventHandler JR.null][_userVector JR.null][_newUserEmailEventHandler JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
        (set! _userEmailEventHandler (JR.send (JR.get-field f_userEmailEventHandlerHashMap this) jm_get_1 _userEmailEventNameData))
        (if (JR.null? _userEmailEventHandler)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Creating New Named UserEmailEventHandler" this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
            (set! _userVector (JR.send (UserEntityFactory.jm_getInstance_0) jm_getStoreManagers_1 _storeFrontInterface))
            (set! _newUserEmailEventHandler (JR.send (EmailEventHandlerUtil.jm_getInstance_0) jm_getEventHandler_3 _abeClientInformation _userEmailEventNameData _userVector))
            (JR.send (JR.get-field f_userEmailEventHandlerHashMap this) jm_put_2 _userEmailEventNameData _newUserEmailEventHandler)
            (jreturn _newUserEmailEventHandler))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Returning existing UserEmailEventHandler" this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
            (jreturn _userEmailEventHandler))))))))
(define (StoreAdminUserEmailEventHandlerSingletons.jclassValue) StoreAdminUserEmailEventHandlerSingletons%)
(JR.registerType "StoreAdminUserEmailEventHandlerSingletons" StoreAdminUserEmailEventHandlerSingletons%)

(define StoreAdminUserEmailEventHandlerSingletons.jcell_instance 'jnone)
(define (StoreAdminUserEmailEventHandlerSingletons.jstatic_instance)
  (when (eq? StoreAdminUserEmailEventHandlerSingletons.jcell_instance 'jnone) (set! StoreAdminUserEmailEventHandlerSingletons.jcell_instance (StoreAdminUserEmailEventHandlerSingletons.jnew_0)))
  StoreAdminUserEmailEventHandlerSingletons.jcell_instance)
(define (StoreAdminUserEmailEventHandlerSingletons.jsetstatic_instance value) (set! StoreAdminUserEmailEventHandlerSingletons.jcell_instance value))

(define (StoreAdminUserEmailEventHandlerSingletons.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_userEmailEventHandlerHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (StoreAdminUserEmailEventHandlerSingletons.jnew_0)
  (define this (new StoreAdminUserEmailEventHandlerSingletons% [jclass "StoreAdminUserEmailEventHandlerSingletons"]))
  (StoreAdminUserEmailEventHandlerSingletons.jinit_0 this)
  this)

(define (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreAdminUserEmailEventHandlerSingletons.jstatic_instance)))))



