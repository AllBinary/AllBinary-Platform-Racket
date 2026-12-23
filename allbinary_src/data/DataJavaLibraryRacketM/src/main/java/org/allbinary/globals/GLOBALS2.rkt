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
;; package org.allbinary.globals

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GLOBALS2%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.globals.GLOBALS2")))
(define (GLOBALS2.jclassValue) GLOBALS2%)
(JR.registerType "GLOBALS2" GLOBALS2%)

(define GLOBALS2.jcell_GETCURRENTLOCATION 'jnone)
(define (GLOBALS2.jstatic_GETCURRENTLOCATION)
  (when (eq? GLOBALS2.jcell_GETCURRENTLOCATION 'jnone) (set! GLOBALS2.jcell_GETCURRENTLOCATION "Get Current Location"))
  GLOBALS2.jcell_GETCURRENTLOCATION)
(define (GLOBALS2.jsetstatic_GETCURRENTLOCATION value) (set! GLOBALS2.jcell_GETCURRENTLOCATION value))

(define GLOBALS2.jcell_GETCURRENTHOMELOCATION 'jnone)
(define (GLOBALS2.jstatic_GETCURRENTHOMELOCATION)
  (when (eq? GLOBALS2.jcell_GETCURRENTHOMELOCATION 'jnone) (set! GLOBALS2.jcell_GETCURRENTHOMELOCATION "Get Current Home Location"))
  GLOBALS2.jcell_GETCURRENTHOMELOCATION)
(define (GLOBALS2.jsetstatic_GETCURRENTHOMELOCATION value) (set! GLOBALS2.jcell_GETCURRENTHOMELOCATION value))

(define GLOBALS2.jcell_GENERATEALLSTORES 'jnone)
(define (GLOBALS2.jstatic_GENERATEALLSTORES)
  (when (eq? GLOBALS2.jcell_GENERATEALLSTORES 'jnone) (set! GLOBALS2.jcell_GENERATEALLSTORES "Generate All Stores"))
  GLOBALS2.jcell_GENERATEALLSTORES)
(define (GLOBALS2.jsetstatic_GENERATEALLSTORES value) (set! GLOBALS2.jcell_GENERATEALLSTORES value))

(define GLOBALS2.jcell_LICENSEAGREEMENT 'jnone)
(define (GLOBALS2.jstatic_LICENSEAGREEMENT)
  (when (eq? GLOBALS2.jcell_LICENSEAGREEMENT 'jnone) (set! GLOBALS2.jcell_LICENSEAGREEMENT "License Agreement"))
  GLOBALS2.jcell_LICENSEAGREEMENT)
(define (GLOBALS2.jsetstatic_LICENSEAGREEMENT value) (set! GLOBALS2.jcell_LICENSEAGREEMENT value))

(define GLOBALS2.jcell_CREATEDATABASES 'jnone)
(define (GLOBALS2.jstatic_CREATEDATABASES)
  (when (eq? GLOBALS2.jcell_CREATEDATABASES 'jnone) (set! GLOBALS2.jcell_CREATEDATABASES "Create Databases"))
  GLOBALS2.jcell_CREATEDATABASES)
(define (GLOBALS2.jsetstatic_CREATEDATABASES value) (set! GLOBALS2.jcell_CREATEDATABASES value))

(define GLOBALS2.jcell_VIEWNAME 'jnone)
(define (GLOBALS2.jstatic_VIEWNAME)
  (when (eq? GLOBALS2.jcell_VIEWNAME 'jnone) (set! GLOBALS2.jcell_VIEWNAME "VIEW_NAME"))
  GLOBALS2.jcell_VIEWNAME)
(define (GLOBALS2.jsetstatic_VIEWNAME value) (set! GLOBALS2.jcell_VIEWNAME value))

(define GLOBALS2.jcell_SETSHIPPINGTYPE 'jnone)
(define (GLOBALS2.jstatic_SETSHIPPINGTYPE)
  (when (eq? GLOBALS2.jcell_SETSHIPPINGTYPE 'jnone) (set! GLOBALS2.jcell_SETSHIPPINGTYPE "Set Shipping Type"))
  GLOBALS2.jcell_SETSHIPPINGTYPE)
(define (GLOBALS2.jsetstatic_SETSHIPPINGTYPE value) (set! GLOBALS2.jcell_SETSHIPPINGTYPE value))

(define GLOBALS2.jcell_VIEWSUMMARY 'jnone)
(define (GLOBALS2.jstatic_VIEWSUMMARY)
  (when (eq? GLOBALS2.jcell_VIEWSUMMARY 'jnone) (set! GLOBALS2.jcell_VIEWSUMMARY "View Summary"))
  GLOBALS2.jcell_VIEWSUMMARY)
(define (GLOBALS2.jsetstatic_VIEWSUMMARY value) (set! GLOBALS2.jcell_VIEWSUMMARY value))

(define GLOBALS2.jcell_SET 'jnone)
(define (GLOBALS2.jstatic_SET)
  (when (eq? GLOBALS2.jcell_SET 'jnone) (set! GLOBALS2.jcell_SET "Set"))
  GLOBALS2.jcell_SET)
(define (GLOBALS2.jsetstatic_SET value) (set! GLOBALS2.jcell_SET value))

(define GLOBALS2.jcell_SELECT 'jnone)
(define (GLOBALS2.jstatic_SELECT)
  (when (eq? GLOBALS2.jcell_SELECT 'jnone) (set! GLOBALS2.jcell_SELECT "Select"))
  GLOBALS2.jcell_SELECT)
(define (GLOBALS2.jsetstatic_SELECT value) (set! GLOBALS2.jcell_SELECT value))

(define GLOBALS2.jcell_SELECTNEW 'jnone)
(define (GLOBALS2.jstatic_SELECTNEW)
  (when (eq? GLOBALS2.jcell_SELECTNEW 'jnone) (set! GLOBALS2.jcell_SELECTNEW "Select New"))
  GLOBALS2.jcell_SELECTNEW)
(define (GLOBALS2.jsetstatic_SELECTNEW value) (set! GLOBALS2.jcell_SELECTNEW value))

(define GLOBALS2.jcell_SELECTEXISTING 'jnone)
(define (GLOBALS2.jstatic_SELECTEXISTING)
  (when (eq? GLOBALS2.jcell_SELECTEXISTING 'jnone) (set! GLOBALS2.jcell_SELECTEXISTING "Select Existing"))
  GLOBALS2.jcell_SELECTEXISTING)
(define (GLOBALS2.jsetstatic_SELECTEXISTING value) (set! GLOBALS2.jcell_SELECTEXISTING value))

(define GLOBALS2.jcell_PROCESS 'jnone)
(define (GLOBALS2.jstatic_PROCESS)
  (when (eq? GLOBALS2.jcell_PROCESS 'jnone) (set! GLOBALS2.jcell_PROCESS "Process"))
  GLOBALS2.jcell_PROCESS)
(define (GLOBALS2.jsetstatic_PROCESS value) (set! GLOBALS2.jcell_PROCESS value))

(define GLOBALS2.jcell_LOGINSUCCESS 'jnone)
(define (GLOBALS2.jstatic_LOGINSUCCESS)
  (when (eq? GLOBALS2.jcell_LOGINSUCCESS 'jnone) (set! GLOBALS2.jcell_LOGINSUCCESS "Login Successful"))
  GLOBALS2.jcell_LOGINSUCCESS)
(define (GLOBALS2.jsetstatic_LOGINSUCCESS value) (set! GLOBALS2.jcell_LOGINSUCCESS value))

(define GLOBALS2.jcell_LOGINFAILED 'jnone)
(define (GLOBALS2.jstatic_LOGINFAILED)
  (when (eq? GLOBALS2.jcell_LOGINFAILED 'jnone) (set! GLOBALS2.jcell_LOGINFAILED "Login Failed"))
  GLOBALS2.jcell_LOGINFAILED)
(define (GLOBALS2.jsetstatic_LOGINFAILED value) (set! GLOBALS2.jcell_LOGINFAILED value))

(define GLOBALS2.jcell_NONE 'jnone)
(define (GLOBALS2.jstatic_NONE)
  (when (eq? GLOBALS2.jcell_NONE 'jnone) (set! GLOBALS2.jcell_NONE "None"))
  GLOBALS2.jcell_NONE)
(define (GLOBALS2.jsetstatic_NONE value) (set! GLOBALS2.jcell_NONE value))

(define GLOBALS2.jcell_TOP 'jnone)
(define (GLOBALS2.jstatic_TOP)
  (when (eq? GLOBALS2.jcell_TOP 'jnone) (set! GLOBALS2.jcell_TOP "Top"))
  GLOBALS2.jcell_TOP)
(define (GLOBALS2.jsetstatic_TOP value) (set! GLOBALS2.jcell_TOP value))

(define GLOBALS2.jcell_LEFT 'jnone)
(define (GLOBALS2.jstatic_LEFT)
  (when (eq? GLOBALS2.jcell_LEFT 'jnone) (set! GLOBALS2.jcell_LEFT "Left"))
  GLOBALS2.jcell_LEFT)
(define (GLOBALS2.jsetstatic_LEFT value) (set! GLOBALS2.jcell_LEFT value))

(define GLOBALS2.jcell_RIGHT 'jnone)
(define (GLOBALS2.jstatic_RIGHT)
  (when (eq? GLOBALS2.jcell_RIGHT 'jnone) (set! GLOBALS2.jcell_RIGHT "Right"))
  GLOBALS2.jcell_RIGHT)
(define (GLOBALS2.jsetstatic_RIGHT value) (set! GLOBALS2.jcell_RIGHT value))

(define GLOBALS2.jcell_BACK 'jnone)
(define (GLOBALS2.jstatic_BACK)
  (when (eq? GLOBALS2.jcell_BACK 'jnone) (set! GLOBALS2.jcell_BACK "Back"))
  GLOBALS2.jcell_BACK)
(define (GLOBALS2.jsetstatic_BACK value) (set! GLOBALS2.jcell_BACK value))

(define GLOBALS2.jcell_BOTTOM 'jnone)
(define (GLOBALS2.jstatic_BOTTOM)
  (when (eq? GLOBALS2.jcell_BOTTOM 'jnone) (set! GLOBALS2.jcell_BOTTOM "Bottom"))
  GLOBALS2.jcell_BOTTOM)
(define (GLOBALS2.jsetstatic_BOTTOM value) (set! GLOBALS2.jcell_BOTTOM value))

(define GLOBALS2.jcell_FRONT 'jnone)
(define (GLOBALS2.jstatic_FRONT)
  (when (eq? GLOBALS2.jcell_FRONT 'jnone) (set! GLOBALS2.jcell_FRONT "Front"))
  GLOBALS2.jcell_FRONT)
(define (GLOBALS2.jsetstatic_FRONT value) (set! GLOBALS2.jcell_FRONT value))

(define GLOBALS2.jcell_AUTHORIZE 'jnone)
(define (GLOBALS2.jstatic_AUTHORIZE)
  (when (eq? GLOBALS2.jcell_AUTHORIZE 'jnone) (set! GLOBALS2.jcell_AUTHORIZE "Authorize"))
  GLOBALS2.jcell_AUTHORIZE)
(define (GLOBALS2.jsetstatic_AUTHORIZE value) (set! GLOBALS2.jcell_AUTHORIZE value))

(define GLOBALS2.jcell_AUTHORIZEANDEVALBODY 'jnone)
(define (GLOBALS2.jstatic_AUTHORIZEANDEVALBODY)
  (when (eq? GLOBALS2.jcell_AUTHORIZEANDEVALBODY 'jnone) (set! GLOBALS2.jcell_AUTHORIZEANDEVALBODY "Authorize AND EVAL BODY"))
  GLOBALS2.jcell_AUTHORIZEANDEVALBODY)
(define (GLOBALS2.jsetstatic_AUTHORIZEANDEVALBODY value) (set! GLOBALS2.jcell_AUTHORIZEANDEVALBODY value))

(define GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR 'jnone)
(define (GLOBALS2.jstatic_AUTHORIZEANDEVALBODYONERROR)
  (when (eq? GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR 'jnone) (set! GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR "Authorize AND EVAL BODY On Error"))
  GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR)
(define (GLOBALS2.jsetstatic_AUTHORIZEANDEVALBODYONERROR value) (set! GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR value))

(define GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR 'jnone)
(define (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)
  (when (eq? GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR 'jnone) (set! GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR "Authorize Order Eval On Error"))
  GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR)
(define (GLOBALS2.jsetstatic_AUTHORIZEORDEREVALBODYONERROR value) (set! GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR value))

(define GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR 'jnone)
(define (GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR)
  (when (eq? GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR 'jnone) (set! GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR "Authorize Form Eval On Error"))
  GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR)
(define (GLOBALS2.jsetstatic_AUTHORIZEFORMEVALBODYONERROR value) (set! GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR value))

(define GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY 'jnone)
(define (GLOBALS2.jstatic_AUTHORIZEORDERANDSKIPBODY)
  (when (eq? GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY 'jnone) (set! GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY "Authorize Order Skip"))
  GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY)
(define (GLOBALS2.jsetstatic_AUTHORIZEORDERANDSKIPBODY value) (set! GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY value))

(define GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY 'jnone)
(define (GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY)
  (when (eq? GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY 'jnone) (set! GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY "Authorize Order Eval"))
  GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY)
(define (GLOBALS2.jsetstatic_AUTHORIZEORDERANDEVALBODY value) (set! GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY value))

(define GLOBALS2.jcell_EDITPRICING 'jnone)
(define (GLOBALS2.jstatic_EDITPRICING)
  (when (eq? GLOBALS2.jcell_EDITPRICING 'jnone) (set! GLOBALS2.jcell_EDITPRICING "Edit Pricing"))
  GLOBALS2.jcell_EDITPRICING)
(define (GLOBALS2.jsetstatic_EDITPRICING value) (set! GLOBALS2.jcell_EDITPRICING value))

(define GLOBALS2.jcell_UPDATEPRICING 'jnone)
(define (GLOBALS2.jstatic_UPDATEPRICING)
  (when (eq? GLOBALS2.jcell_UPDATEPRICING 'jnone) (set! GLOBALS2.jcell_UPDATEPRICING "Update Pricing"))
  GLOBALS2.jcell_UPDATEPRICING)
(define (GLOBALS2.jsetstatic_UPDATEPRICING value) (set! GLOBALS2.jcell_UPDATEPRICING value))

(define GLOBALS2.jcell_SETPAYMENTMETHOD 'jnone)
(define (GLOBALS2.jstatic_SETPAYMENTMETHOD)
  (when (eq? GLOBALS2.jcell_SETPAYMENTMETHOD 'jnone) (set! GLOBALS2.jcell_SETPAYMENTMETHOD "Set Payment Method"))
  GLOBALS2.jcell_SETPAYMENTMETHOD)
(define (GLOBALS2.jsetstatic_SETPAYMENTMETHOD value) (set! GLOBALS2.jcell_SETPAYMENTMETHOD value))

(define GLOBALS2.jcell_BACKUP 'jnone)
(define (GLOBALS2.jstatic_BACKUP)
  (when (eq? GLOBALS2.jcell_BACKUP 'jnone) (set! GLOBALS2.jcell_BACKUP "Backup"))
  GLOBALS2.jcell_BACKUP)
(define (GLOBALS2.jsetstatic_BACKUP value) (set! GLOBALS2.jcell_BACKUP value))

(define GLOBALS2.jcell_RESTORE 'jnone)
(define (GLOBALS2.jstatic_RESTORE)
  (when (eq? GLOBALS2.jcell_RESTORE 'jnone) (set! GLOBALS2.jcell_RESTORE "Restore"))
  GLOBALS2.jcell_RESTORE)
(define (GLOBALS2.jsetstatic_RESTORE value) (set! GLOBALS2.jcell_RESTORE value))

(define GLOBALS2.jcell_SUMMARY 'jnone)
(define (GLOBALS2.jstatic_SUMMARY)
  (when (eq? GLOBALS2.jcell_SUMMARY 'jnone) (set! GLOBALS2.jcell_SUMMARY "Summary"))
  GLOBALS2.jcell_SUMMARY)
(define (GLOBALS2.jsetstatic_SUMMARY value) (set! GLOBALS2.jcell_SUMMARY value))

(define GLOBALS2.jcell_DESCRIPTION 'jnone)
(define (GLOBALS2.jstatic_DESCRIPTION)
  (when (eq? GLOBALS2.jcell_DESCRIPTION 'jnone) (set! GLOBALS2.jcell_DESCRIPTION "Description"))
  GLOBALS2.jcell_DESCRIPTION)
(define (GLOBALS2.jsetstatic_DESCRIPTION value) (set! GLOBALS2.jcell_DESCRIPTION value))

(define GLOBALS2.jcell_IMG 'jnone)
(define (GLOBALS2.jstatic_IMG)
  (when (eq? GLOBALS2.jcell_IMG 'jnone) (set! GLOBALS2.jcell_IMG "img"))
  GLOBALS2.jcell_IMG)
(define (GLOBALS2.jsetstatic_IMG value) (set! GLOBALS2.jcell_IMG value))

(define GLOBALS2.jcell_HREF 'jnone)
(define (GLOBALS2.jstatic_HREF)
  (when (eq? GLOBALS2.jcell_HREF 'jnone) (set! GLOBALS2.jcell_HREF "href"))
  GLOBALS2.jcell_HREF)
(define (GLOBALS2.jsetstatic_HREF value) (set! GLOBALS2.jcell_HREF value))

(define GLOBALS2.jcell_KEYWORD 'jnone)
(define (GLOBALS2.jstatic_KEYWORD)
  (when (eq? GLOBALS2.jcell_KEYWORD 'jnone) (set! GLOBALS2.jcell_KEYWORD "keyword"))
  GLOBALS2.jcell_KEYWORD)
(define (GLOBALS2.jsetstatic_KEYWORD value) (set! GLOBALS2.jcell_KEYWORD value))

(define GLOBALS2.jcell_TYPE 'jnone)
(define (GLOBALS2.jstatic_TYPE)
  (when (eq? GLOBALS2.jcell_TYPE 'jnone) (set! GLOBALS2.jcell_TYPE "TYPE"))
  GLOBALS2.jcell_TYPE)
(define (GLOBALS2.jsetstatic_TYPE value) (set! GLOBALS2.jcell_TYPE value))

(define GLOBALS2.jcell_DATA 'jnone)
(define (GLOBALS2.jstatic_DATA)
  (when (eq? GLOBALS2.jcell_DATA 'jnone) (set! GLOBALS2.jcell_DATA "DATA"))
  GLOBALS2.jcell_DATA)
(define (GLOBALS2.jsetstatic_DATA value) (set! GLOBALS2.jcell_DATA value))

(define GLOBALS2.jcell_NUM 'jnone)
(define (GLOBALS2.jstatic_NUM)
  (when (eq? GLOBALS2.jcell_NUM 'jnone) (set! GLOBALS2.jcell_NUM "NUM"))
  GLOBALS2.jcell_NUM)
(define (GLOBALS2.jsetstatic_NUM value) (set! GLOBALS2.jcell_NUM value))

(define GLOBALS2.jcell_PRICE 'jnone)
(define (GLOBALS2.jstatic_PRICE)
  (when (eq? GLOBALS2.jcell_PRICE 'jnone) (set! GLOBALS2.jcell_PRICE "PRICE"))
  GLOBALS2.jcell_PRICE)
(define (GLOBALS2.jsetstatic_PRICE value) (set! GLOBALS2.jcell_PRICE value))

(define GLOBALS2.jcell_REGISTER 'jnone)
(define (GLOBALS2.jstatic_REGISTER)
  (when (eq? GLOBALS2.jcell_REGISTER 'jnone) (set! GLOBALS2.jcell_REGISTER "Register"))
  GLOBALS2.jcell_REGISTER)
(define (GLOBALS2.jsetstatic_REGISTER value) (set! GLOBALS2.jcell_REGISTER value))

(define GLOBALS2.jcell_CHECKOUT 'jnone)
(define (GLOBALS2.jstatic_CHECKOUT)
  (when (eq? GLOBALS2.jcell_CHECKOUT 'jnone) (set! GLOBALS2.jcell_CHECKOUT "Checkout"))
  GLOBALS2.jcell_CHECKOUT)
(define (GLOBALS2.jsetstatic_CHECKOUT value) (set! GLOBALS2.jcell_CHECKOUT value))

(define GLOBALS2.jcell_ADMINCOMMAND 'jnone)
(define (GLOBALS2.jstatic_ADMINCOMMAND)
  (when (eq? GLOBALS2.jcell_ADMINCOMMAND 'jnone) (set! GLOBALS2.jcell_ADMINCOMMAND "AdminCommand"))
  GLOBALS2.jcell_ADMINCOMMAND)
(define (GLOBALS2.jsetstatic_ADMINCOMMAND value) (set! GLOBALS2.jcell_ADMINCOMMAND value))

(define GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED 'jnone)
(define (GLOBALS2.jstatic_PROCESSBODYIFNOTAUTHENTICATED)
  (when (eq? GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED 'jnone) (set! GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED "Not Authenticated"))
  GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED)
(define (GLOBALS2.jsetstatic_PROCESSBODYIFNOTAUTHENTICATED value) (set! GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED value))

(define GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED 'jnone)
(define (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)
  (when (eq? GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED 'jnone) (set! GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED "Authenticated"))
  GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED)
(define (GLOBALS2.jsetstatic_PROCESSBODYIFAUTHENTICATED value) (set! GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED value))

(define GLOBALS2.jcell_PROCESSTRANSACTION 'jnone)
(define (GLOBALS2.jstatic_PROCESSTRANSACTION)
  (when (eq? GLOBALS2.jcell_PROCESSTRANSACTION 'jnone) (set! GLOBALS2.jcell_PROCESSTRANSACTION "Process Transaction"))
  GLOBALS2.jcell_PROCESSTRANSACTION)
(define (GLOBALS2.jsetstatic_PROCESSTRANSACTION value) (set! GLOBALS2.jcell_PROCESSTRANSACTION value))

(define GLOBALS2.jcell_NEWPASSWORD 'jnone)
(define (GLOBALS2.jstatic_NEWPASSWORD)
  (when (eq? GLOBALS2.jcell_NEWPASSWORD 'jnone) (set! GLOBALS2.jcell_NEWPASSWORD "New Password"))
  GLOBALS2.jcell_NEWPASSWORD)
(define (GLOBALS2.jsetstatic_NEWPASSWORD value) (set! GLOBALS2.jcell_NEWPASSWORD value))

(define GLOBALS2.jcell_CHANGEPASSWORD 'jnone)
(define (GLOBALS2.jstatic_CHANGEPASSWORD)
  (when (eq? GLOBALS2.jcell_CHANGEPASSWORD 'jnone) (set! GLOBALS2.jcell_CHANGEPASSWORD "Change Password"))
  GLOBALS2.jcell_CHANGEPASSWORD)
(define (GLOBALS2.jsetstatic_CHANGEPASSWORD value) (set! GLOBALS2.jcell_CHANGEPASSWORD value))

(define GLOBALS2.jcell_JDBCDRIVER 'jnone)
(define (GLOBALS2.jstatic_JDBCDRIVER)
  (when (eq? GLOBALS2.jcell_JDBCDRIVER 'jnone) (set! GLOBALS2.jcell_JDBCDRIVER "Jdbc Driver"))
  GLOBALS2.jcell_JDBCDRIVER)
(define (GLOBALS2.jsetstatic_JDBCDRIVER value) (set! GLOBALS2.jcell_JDBCDRIVER value))

(define GLOBALS2.jcell_WEBAPPPATH 'jnone)
(define (GLOBALS2.jstatic_WEBAPPPATH)
  (when (eq? GLOBALS2.jcell_WEBAPPPATH 'jnone) (set! GLOBALS2.jcell_WEBAPPPATH "Webapp Path"))
  GLOBALS2.jcell_WEBAPPPATH)
(define (GLOBALS2.jsetstatic_WEBAPPPATH value) (set! GLOBALS2.jcell_WEBAPPPATH value))

(define GLOBALS2.jcell_AMOUNTVALUE 'jnone)
(define (GLOBALS2.jstatic_AMOUNTVALUE)
  (when (eq? GLOBALS2.jcell_AMOUNTVALUE 'jnone) (set! GLOBALS2.jcell_AMOUNTVALUE "Amount Value"))
  GLOBALS2.jcell_AMOUNTVALUE)
(define (GLOBALS2.jsetstatic_AMOUNTVALUE value) (set! GLOBALS2.jcell_AMOUNTVALUE value))

(define GLOBALS2.jcell_GETORDERIDFROMSESSION 'jnone)
(define (GLOBALS2.jstatic_GETORDERIDFROMSESSION)
  (when (eq? GLOBALS2.jcell_GETORDERIDFROMSESSION 'jnone) (set! GLOBALS2.jcell_GETORDERIDFROMSESSION "Get Order Id From Session"))
  GLOBALS2.jcell_GETORDERIDFROMSESSION)
(define (GLOBALS2.jsetstatic_GETORDERIDFROMSESSION value) (set! GLOBALS2.jcell_GETORDERIDFROMSESSION value))

(define GLOBALS2.jcell_SETUPPAYMENTMETHODS 'jnone)
(define (GLOBALS2.jstatic_SETUPPAYMENTMETHODS)
  (when (eq? GLOBALS2.jcell_SETUPPAYMENTMETHODS 'jnone) (set! GLOBALS2.jcell_SETUPPAYMENTMETHODS "Setup Payment Methods"))
  GLOBALS2.jcell_SETUPPAYMENTMETHODS)
(define (GLOBALS2.jsetstatic_SETUPPAYMENTMETHODS value) (set! GLOBALS2.jcell_SETUPPAYMENTMETHODS value))

(define GLOBALS2.jcell_CANCELSTOREFRONT 'jnone)
(define (GLOBALS2.jstatic_CANCELSTOREFRONT)
  (when (eq? GLOBALS2.jcell_CANCELSTOREFRONT 'jnone) (set! GLOBALS2.jcell_CANCELSTOREFRONT "Cancel Store Front"))
  GLOBALS2.jcell_CANCELSTOREFRONT)
(define (GLOBALS2.jsetstatic_CANCELSTOREFRONT value) (set! GLOBALS2.jcell_CANCELSTOREFRONT value))

(define GLOBALS2.jcell_ADJUST 'jnone)
(define (GLOBALS2.jstatic_ADJUST)
  (when (eq? GLOBALS2.jcell_ADJUST 'jnone) (set! GLOBALS2.jcell_ADJUST "Adjust"))
  GLOBALS2.jcell_ADJUST)
(define (GLOBALS2.jsetstatic_ADJUST value) (set! GLOBALS2.jcell_ADJUST value))

(define GLOBALS2.jcell_ISASUBSET 'jnone)
(define (GLOBALS2.jstatic_ISASUBSET)
  (when (eq? GLOBALS2.jcell_ISASUBSET 'jnone) (set! GLOBALS2.jcell_ISASUBSET "Is a Subset"))
  GLOBALS2.jcell_ISASUBSET)
(define (GLOBALS2.jsetstatic_ISASUBSET value) (set! GLOBALS2.jcell_ISASUBSET value))

(define GLOBALS2.jcell_NOTASUBSET 'jnone)
(define (GLOBALS2.jstatic_NOTASUBSET)
  (when (eq? GLOBALS2.jcell_NOTASUBSET 'jnone) (set! GLOBALS2.jcell_NOTASUBSET "Not a Subset"))
  GLOBALS2.jcell_NOTASUBSET)
(define (GLOBALS2.jsetstatic_NOTASUBSET value) (set! GLOBALS2.jcell_NOTASUBSET value))

(define GLOBALS2.jcell_GENERATE 'jnone)
(define (GLOBALS2.jstatic_GENERATE)
  (when (eq? GLOBALS2.jcell_GENERATE 'jnone) (set! GLOBALS2.jcell_GENERATE "Generate"))
  GLOBALS2.jcell_GENERATE)
(define (GLOBALS2.jsetstatic_GENERATE value) (set! GLOBALS2.jcell_GENERATE value))

(define GLOBALS2.jcell_VIEW 'jnone)
(define (GLOBALS2.jstatic_VIEW)
  (when (eq? GLOBALS2.jcell_VIEW 'jnone) (set! GLOBALS2.jcell_VIEW "View"))
  GLOBALS2.jcell_VIEW)
(define (GLOBALS2.jsetstatic_VIEW value) (set! GLOBALS2.jcell_VIEW value))

(define GLOBALS2.jcell_EDIT 'jnone)
(define (GLOBALS2.jstatic_EDIT)
  (when (eq? GLOBALS2.jcell_EDIT 'jnone) (set! GLOBALS2.jcell_EDIT "Edit"))
  GLOBALS2.jcell_EDIT)
(define (GLOBALS2.jsetstatic_EDIT value) (set! GLOBALS2.jcell_EDIT value))

(define GLOBALS2.jcell_NEW 'jnone)
(define (GLOBALS2.jstatic_NEW)
  (when (eq? GLOBALS2.jcell_NEW 'jnone) (set! GLOBALS2.jcell_NEW "New"))
  GLOBALS2.jcell_NEW)
(define (GLOBALS2.jsetstatic_NEW value) (set! GLOBALS2.jcell_NEW value))

(define GLOBALS2.jcell_SEARCH 'jnone)
(define (GLOBALS2.jstatic_SEARCH)
  (when (eq? GLOBALS2.jcell_SEARCH 'jnone) (set! GLOBALS2.jcell_SEARCH "Search"))
  GLOBALS2.jcell_SEARCH)
(define (GLOBALS2.jsetstatic_SEARCH value) (set! GLOBALS2.jcell_SEARCH value))

(define (GLOBALS2.jinit_0 this)
  (void))
(define (GLOBALS2.jnew_0)
  (define this (new GLOBALS2% [jclass "GLOBALS2"]))
  (GLOBALS2.jinit_0 this)
  this)



