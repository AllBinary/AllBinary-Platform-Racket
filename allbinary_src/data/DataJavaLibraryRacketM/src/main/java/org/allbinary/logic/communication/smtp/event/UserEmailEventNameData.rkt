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
;; package org.allbinary.logic.communication.smtp.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_PREPROCESSING OrderHistoryData.jstatic_PROCESSING OrderHistoryData.jstatic_CANCELLED OrderHistoryData.jstatic_PARTIALLYSHIPPED OrderHistoryData.jstatic_SHIPPED)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define UserEmailEventNameData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData")
    (field [f_eventNameId 0])
    (field [f_eventHandlerName JR.null])
    (define/public (jm_initNextId_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_eventNameId this (UserEmailEventNameData.jstatic_nextId))
        (set! UserEmailEventNameData.jcell_nextId (JR.i32 (+ (UserEmailEventNameData.jstatic_nextId) 1))))))
    (define/public (jm_isEvent_1 _userEmailEventNameString)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (UserEmailEventNameData.jstatic_userNameEvenNameHashMap) jm_containsKey_1 _userEmailEventNameString)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_eventHandlerName this)))))))
(define (UserEmailEventNameData.jclassValue) UserEmailEventNameData%)
(JR.registerType "UserEmailEventNameData" UserEmailEventNameData%)

(define UserEmailEventNameData.jcell_userNameEvenNameHashMap 'jnone)
(define (UserEmailEventNameData.jstatic_userNameEvenNameHashMap)
  (when (eq? UserEmailEventNameData.jcell_userNameEvenNameHashMap 'jnone) (set! UserEmailEventNameData.jcell_userNameEvenNameHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))
  UserEmailEventNameData.jcell_userNameEvenNameHashMap)
(define (UserEmailEventNameData.jsetstatic_userNameEvenNameHashMap value) (set! UserEmailEventNameData.jcell_userNameEvenNameHashMap value))

(define UserEmailEventNameData.jcell_nextId 'jnone)
(define (UserEmailEventNameData.jstatic_nextId)
  (when (eq? UserEmailEventNameData.jcell_nextId 'jnone) (set! UserEmailEventNameData.jcell_nextId 0))
  UserEmailEventNameData.jcell_nextId)
(define (UserEmailEventNameData.jsetstatic_nextId value) (set! UserEmailEventNameData.jcell_nextId value))

(define UserEmailEventNameData.jcell_INSTALLER 'jnone)
(define (UserEmailEventNameData.jstatic_INSTALLER)
  (when (eq? UserEmailEventNameData.jcell_INSTALLER 'jnone) (set! UserEmailEventNameData.jcell_INSTALLER (UserEmailEventNameData.jnew_1 "Installer")))
  UserEmailEventNameData.jcell_INSTALLER)
(define (UserEmailEventNameData.jsetstatic_INSTALLER value) (set! UserEmailEventNameData.jcell_INSTALLER value))

(define UserEmailEventNameData.jcell_EXCEPTION 'jnone)
(define (UserEmailEventNameData.jstatic_EXCEPTION)
  (when (eq? UserEmailEventNameData.jcell_EXCEPTION 'jnone) (set! UserEmailEventNameData.jcell_EXCEPTION (UserEmailEventNameData.jnew_1 "Exception")))
  UserEmailEventNameData.jcell_EXCEPTION)
(define (UserEmailEventNameData.jsetstatic_EXCEPTION value) (set! UserEmailEventNameData.jcell_EXCEPTION value))

(define UserEmailEventNameData.jcell_LOGGEDEXCEPTION 'jnone)
(define (UserEmailEventNameData.jstatic_LOGGEDEXCEPTION)
  (when (eq? UserEmailEventNameData.jcell_LOGGEDEXCEPTION 'jnone) (set! UserEmailEventNameData.jcell_LOGGEDEXCEPTION (UserEmailEventNameData.jnew_1 "Logged Exception")))
  UserEmailEventNameData.jcell_LOGGEDEXCEPTION)
(define (UserEmailEventNameData.jsetstatic_LOGGEDEXCEPTION value) (set! UserEmailEventNameData.jcell_LOGGEDEXCEPTION value))

(define UserEmailEventNameData.jcell_ERROR 'jnone)
(define (UserEmailEventNameData.jstatic_ERROR)
  (when (eq? UserEmailEventNameData.jcell_ERROR 'jnone) (set! UserEmailEventNameData.jcell_ERROR (UserEmailEventNameData.jnew_1 "Error")))
  UserEmailEventNameData.jcell_ERROR)
(define (UserEmailEventNameData.jsetstatic_ERROR value) (set! UserEmailEventNameData.jcell_ERROR value))

(define UserEmailEventNameData.jcell_OUTOFMEMORY 'jnone)
(define (UserEmailEventNameData.jstatic_OUTOFMEMORY)
  (when (eq? UserEmailEventNameData.jcell_OUTOFMEMORY 'jnone) (set! UserEmailEventNameData.jcell_OUTOFMEMORY (UserEmailEventNameData.jnew_1 "Out Of Memory Error")))
  UserEmailEventNameData.jcell_OUTOFMEMORY)
(define (UserEmailEventNameData.jsetstatic_OUTOFMEMORY value) (set! UserEmailEventNameData.jcell_OUTOFMEMORY value))

(define UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES 'jnone)
(define (UserEmailEventNameData.jstatic_ADMINGENERATINGSTATICPAGES)
  (when (eq? UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES 'jnone) (set! UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES (UserEmailEventNameData.jnew_1 "Admin Generating Static Pages")))
  UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES)
(define (UserEmailEventNameData.jsetstatic_ADMINGENERATINGSTATICPAGES value) (set! UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES value))

(define UserEmailEventNameData.jcell_STOREERROROCCURRED 'jnone)
(define (UserEmailEventNameData.jstatic_STOREERROROCCURRED)
  (when (eq? UserEmailEventNameData.jcell_STOREERROROCCURRED 'jnone) (set! UserEmailEventNameData.jcell_STOREERROROCCURRED (UserEmailEventNameData.jnew_1 "Store Error Occurred")))
  UserEmailEventNameData.jcell_STOREERROROCCURRED)
(define (UserEmailEventNameData.jsetstatic_STOREERROROCCURRED value) (set! UserEmailEventNameData.jcell_STOREERROROCCURRED value))

(define UserEmailEventNameData.jcell_STOREOUTOFMEMORY 'jnone)
(define (UserEmailEventNameData.jstatic_STOREOUTOFMEMORY)
  (when (eq? UserEmailEventNameData.jcell_STOREOUTOFMEMORY 'jnone) (set! UserEmailEventNameData.jcell_STOREOUTOFMEMORY (UserEmailEventNameData.jnew_1 "Store Out Of Memory Error")))
  UserEmailEventNameData.jcell_STOREOUTOFMEMORY)
(define (UserEmailEventNameData.jsetstatic_STOREOUTOFMEMORY value) (set! UserEmailEventNameData.jcell_STOREOUTOFMEMORY value))

(define UserEmailEventNameData.jcell_STORECREATED 'jnone)
(define (UserEmailEventNameData.jstatic_STORECREATED)
  (when (eq? UserEmailEventNameData.jcell_STORECREATED 'jnone) (set! UserEmailEventNameData.jcell_STORECREATED (UserEmailEventNameData.jnew_1 "Store Created")))
  UserEmailEventNameData.jcell_STORECREATED)
(define (UserEmailEventNameData.jsetstatic_STORECREATED value) (set! UserEmailEventNameData.jcell_STORECREATED value))

(define UserEmailEventNameData.jcell_STOREOPENED 'jnone)
(define (UserEmailEventNameData.jstatic_STOREOPENED)
  (when (eq? UserEmailEventNameData.jcell_STOREOPENED 'jnone) (set! UserEmailEventNameData.jcell_STOREOPENED (UserEmailEventNameData.jnew_1 "Store Opened")))
  UserEmailEventNameData.jcell_STOREOPENED)
(define (UserEmailEventNameData.jsetstatic_STOREOPENED value) (set! UserEmailEventNameData.jcell_STOREOPENED value))

(define UserEmailEventNameData.jcell_STORECLOSED 'jnone)
(define (UserEmailEventNameData.jstatic_STORECLOSED)
  (when (eq? UserEmailEventNameData.jcell_STORECLOSED 'jnone) (set! UserEmailEventNameData.jcell_STORECLOSED (UserEmailEventNameData.jnew_1 "Store Closed")))
  UserEmailEventNameData.jcell_STORECLOSED)
(define (UserEmailEventNameData.jsetstatic_STORECLOSED value) (set! UserEmailEventNameData.jcell_STORECLOSED value))

(define UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES 'jnone)
(define (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES)
  (when (eq? UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES 'jnone) (set! UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES (UserEmailEventNameData.jnew_1 "Store Generating Static Pages")))
  UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES)
(define (UserEmailEventNameData.jsetstatic_STOREGENERATINGSTATICPAGES value) (set! UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES value))

(define UserEmailEventNameData.jcell_PRODUCTISOUT 'jnone)
(define (UserEmailEventNameData.jstatic_PRODUCTISOUT)
  (when (eq? UserEmailEventNameData.jcell_PRODUCTISOUT 'jnone) (set! UserEmailEventNameData.jcell_PRODUCTISOUT (UserEmailEventNameData.jnew_1 "Product Is Out")))
  UserEmailEventNameData.jcell_PRODUCTISOUT)
(define (UserEmailEventNameData.jsetstatic_PRODUCTISOUT value) (set! UserEmailEventNameData.jcell_PRODUCTISOUT value))

(define UserEmailEventNameData.jcell_PRODUCTISAVAILABLE 'jnone)
(define (UserEmailEventNameData.jstatic_PRODUCTISAVAILABLE)
  (when (eq? UserEmailEventNameData.jcell_PRODUCTISAVAILABLE 'jnone) (set! UserEmailEventNameData.jcell_PRODUCTISAVAILABLE (UserEmailEventNameData.jnew_1 "Product Is Available")))
  UserEmailEventNameData.jcell_PRODUCTISAVAILABLE)
(define (UserEmailEventNameData.jsetstatic_PRODUCTISAVAILABLE value) (set! UserEmailEventNameData.jcell_PRODUCTISAVAILABLE value))

(define UserEmailEventNameData.jcell_PRODUCTISOLD 'jnone)
(define (UserEmailEventNameData.jstatic_PRODUCTISOLD)
  (when (eq? UserEmailEventNameData.jcell_PRODUCTISOLD 'jnone) (set! UserEmailEventNameData.jcell_PRODUCTISOLD (UserEmailEventNameData.jnew_1 "Product Is Old")))
  UserEmailEventNameData.jcell_PRODUCTISOLD)
(define (UserEmailEventNameData.jsetstatic_PRODUCTISOLD value) (set! UserEmailEventNameData.jcell_PRODUCTISOLD value))

(define UserEmailEventNameData.jcell_PRODUCTISONSALE 'jnone)
(define (UserEmailEventNameData.jstatic_PRODUCTISONSALE)
  (when (eq? UserEmailEventNameData.jcell_PRODUCTISONSALE 'jnone) (set! UserEmailEventNameData.jcell_PRODUCTISONSALE (UserEmailEventNameData.jnew_1 "Product Is On Sale")))
  UserEmailEventNameData.jcell_PRODUCTISONSALE)
(define (UserEmailEventNameData.jsetstatic_PRODUCTISONSALE value) (set! UserEmailEventNameData.jcell_PRODUCTISONSALE value))

(define UserEmailEventNameData.jcell_PRODUCTSALEISOVER 'jnone)
(define (UserEmailEventNameData.jstatic_PRODUCTSALEISOVER)
  (when (eq? UserEmailEventNameData.jcell_PRODUCTSALEISOVER 'jnone) (set! UserEmailEventNameData.jcell_PRODUCTSALEISOVER (UserEmailEventNameData.jnew_1 "Product Sale Is Over")))
  UserEmailEventNameData.jcell_PRODUCTSALEISOVER)
(define (UserEmailEventNameData.jsetstatic_PRODUCTSALEISOVER value) (set! UserEmailEventNameData.jcell_PRODUCTSALEISOVER value))

(define UserEmailEventNameData.jcell_ORDERPREPROCESSING 'jnone)
(define (UserEmailEventNameData.jstatic_ORDERPREPROCESSING)
  (when (eq? UserEmailEventNameData.jcell_ORDERPREPROCESSING 'jnone) (set! UserEmailEventNameData.jcell_ORDERPREPROCESSING (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_PREPROCESSING))))
  UserEmailEventNameData.jcell_ORDERPREPROCESSING)
(define (UserEmailEventNameData.jsetstatic_ORDERPREPROCESSING value) (set! UserEmailEventNameData.jcell_ORDERPREPROCESSING value))

(define UserEmailEventNameData.jcell_ORDERPROCESSING 'jnone)
(define (UserEmailEventNameData.jstatic_ORDERPROCESSING)
  (when (eq? UserEmailEventNameData.jcell_ORDERPROCESSING 'jnone) (set! UserEmailEventNameData.jcell_ORDERPROCESSING (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_PROCESSING))))
  UserEmailEventNameData.jcell_ORDERPROCESSING)
(define (UserEmailEventNameData.jsetstatic_ORDERPROCESSING value) (set! UserEmailEventNameData.jcell_ORDERPROCESSING value))

(define UserEmailEventNameData.jcell_ORDERCANCELLED 'jnone)
(define (UserEmailEventNameData.jstatic_ORDERCANCELLED)
  (when (eq? UserEmailEventNameData.jcell_ORDERCANCELLED 'jnone) (set! UserEmailEventNameData.jcell_ORDERCANCELLED (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_CANCELLED))))
  UserEmailEventNameData.jcell_ORDERCANCELLED)
(define (UserEmailEventNameData.jsetstatic_ORDERCANCELLED value) (set! UserEmailEventNameData.jcell_ORDERCANCELLED value))

(define UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED 'jnone)
(define (UserEmailEventNameData.jstatic_ORDERPARTIALLYSHIPPED)
  (when (eq? UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED 'jnone) (set! UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_PARTIALLYSHIPPED))))
  UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED)
(define (UserEmailEventNameData.jsetstatic_ORDERPARTIALLYSHIPPED value) (set! UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED value))

(define UserEmailEventNameData.jcell_ORDERSHIPPED 'jnone)
(define (UserEmailEventNameData.jstatic_ORDERSHIPPED)
  (when (eq? UserEmailEventNameData.jcell_ORDERSHIPPED 'jnone) (set! UserEmailEventNameData.jcell_ORDERSHIPPED (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_SHIPPED))))
  UserEmailEventNameData.jcell_ORDERSHIPPED)
(define (UserEmailEventNameData.jsetstatic_ORDERSHIPPED value) (set! UserEmailEventNameData.jcell_ORDERSHIPPED value))

(define UserEmailEventNameData.jcell_QUOTEREQUEST 'jnone)
(define (UserEmailEventNameData.jstatic_QUOTEREQUEST)
  (when (eq? UserEmailEventNameData.jcell_QUOTEREQUEST 'jnone) (set! UserEmailEventNameData.jcell_QUOTEREQUEST (UserEmailEventNameData.jnew_1 "Quote Request")))
  UserEmailEventNameData.jcell_QUOTEREQUEST)
(define (UserEmailEventNameData.jsetstatic_QUOTEREQUEST value) (set! UserEmailEventNameData.jcell_QUOTEREQUEST value))

(define UserEmailEventNameData.jcell_NEWPASSWORD 'jnone)
(define (UserEmailEventNameData.jstatic_NEWPASSWORD)
  (when (eq? UserEmailEventNameData.jcell_NEWPASSWORD 'jnone) (set! UserEmailEventNameData.jcell_NEWPASSWORD (UserEmailEventNameData.jnew_1 "New Password")))
  UserEmailEventNameData.jcell_NEWPASSWORD)
(define (UserEmailEventNameData.jsetstatic_NEWPASSWORD value) (set! UserEmailEventNameData.jcell_NEWPASSWORD value))

(define (UserEmailEventNameData.jinit_1 this _eventHandlerName)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_eventHandlerName this _eventHandlerName)
        (JR.send this jm_initNextId_0)
        (JR.send (UserEmailEventNameData.jstatic_userNameEvenNameHashMap) jm_put_2 (JR.get-field f_eventHandlerName this) this))))
(define (UserEmailEventNameData.jnew_1 _eventHandlerName)
  (define this (new UserEmailEventNameData% [jclass "UserEmailEventNameData"]))
  (UserEmailEventNameData.jinit_1 this _eventHandlerName)
  this)

(define (UserEmailEventNameData.jm_getInstance_1 _userEmailEventNameString)
    (let ([_userEmailEventNameData JR.null])
      (let/ec jreturn
        (set! _userEmailEventNameData (JR.send (UserEmailEventNameData.jstatic_userNameEvenNameHashMap) jm_get_1 _userEmailEventNameString))
        (if (JR.null? _userEmailEventNameData)
            (begin
            (raise (JR.newException "Exception")))
            (begin
            (jreturn _userEmailEventNameData))))))



