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
;; package org.allbinary.business.context.modules.storefronts

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicStoreFrontInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface")
    (define/public (jm_getTestHtmlPath_0)
      (raise (JR.newException "AbstractMethodError" "getTestHtmlPath")))
    (define/public (jm_getCurrentHostName_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentHostName")))
    (define/public (jm_getCurrentHostNamePath_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentHostNamePath")))
    (define/public (jm_getCurrentHomeHostName_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentHomeHostName")))
    (define/public (jm_getCurrentHomeHostNamePath_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentHomeHostNamePath")))
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getUserName_0)
      (raise (JR.newException "AbstractMethodError" "getUserName")))
    (define/public (jm_getBasketName_0)
      (raise (JR.newException "AbstractMethodError" "getBasketName")))
    (define/public (jm_getHomeHostName_0)
      (raise (JR.newException "AbstractMethodError" "getHomeHostName")))
    (define/public (jm_getHomeHostNamePath_0)
      (raise (JR.newException "AbstractMethodError" "getHomeHostNamePath")))
    (define/public (jm_getHostName_0)
      (raise (JR.newException "AbstractMethodError" "getHostName")))
    (define/public (jm_getHostNamePath_0)
      (raise (JR.newException "AbstractMethodError" "getHostNamePath")))
    (define/public (jm_getTestHomeHostName_0)
      (raise (JR.newException "AbstractMethodError" "getTestHomeHostName")))
    (define/public (jm_getTestHomeHostNamePath_0)
      (raise (JR.newException "AbstractMethodError" "getTestHomeHostNamePath")))
    (define/public (jm_getTestHostName_0)
      (raise (JR.newException "AbstractMethodError" "getTestHostName")))
    (define/public (jm_getTestHostNamePath_0)
      (raise (JR.newException "AbstractMethodError" "getTestHostNamePath")))
    (define/public (jm_getStaticPath_0)
      (raise (JR.newException "AbstractMethodError" "getStaticPath")))
    (define/public (jm_getCategoryPath_0)
      (raise (JR.newException "AbstractMethodError" "getCategoryPath")))
    (define/public (jm_getSubStores_0)
      (raise (JR.newException "AbstractMethodError" "getSubStores")))
    (define/public (jm_getTagLocation_0)
      (raise (JR.newException "AbstractMethodError" "getTagLocation")))
    (define/public (jm_getPackageLocation_0)
      (raise (JR.newException "AbstractMethodError" "getPackageLocation")))
    (define/public (jm_getInventoryControl_0)
      (raise (JR.newException "AbstractMethodError" "getInventoryControl")))
    (define/public (jm_getFtp_0)
      (raise (JR.newException "AbstractMethodError" "getFtp")))
    (define/public (jm_getFtpPath_0)
      (raise (JR.newException "AbstractMethodError" "getFtpPath")))
    (define/public (jm_getFtpUserName_0)
      (raise (JR.newException "AbstractMethodError" "getFtpUserName")))
    (define/public (jm_getFtpPassword_0)
      (raise (JR.newException "AbstractMethodError" "getFtpPassword")))
    (define/public (jm_getTestFtp_0)
      (raise (JR.newException "AbstractMethodError" "getTestFtp")))
    (define/public (jm_getTestFtpPath_0)
      (raise (JR.newException "AbstractMethodError" "getTestFtpPath")))
    (define/public (jm_getTestFtpUserName_0)
      (raise (JR.newException "AbstractMethodError" "getTestFtpUserName")))
    (define/public (jm_getTestFtpPassword_0)
      (raise (JR.newException "AbstractMethodError" "getTestFtpPassword")))
    (define/public (jm_getTimeCreated_0)
      (raise (JR.newException "AbstractMethodError" "getTimeCreated")))
    (define/public (jm_getLastModified_0)
      (raise (JR.newException "AbstractMethodError" "getLastModified")))))
(define (BasicStoreFrontInterface.jclassValue) BasicStoreFrontInterface%)
(JR.registerType "BasicStoreFrontInterface" BasicStoreFrontInterface%)

(define (BasicStoreFrontInterface.jinit_0 this)
  (void))
(define (BasicStoreFrontInterface.jnew_0)
  (define this (new BasicStoreFrontInterface% [jclass "BasicStoreFrontInterface"]))
  (BasicStoreFrontInterface.jinit_0 this)
  this)



