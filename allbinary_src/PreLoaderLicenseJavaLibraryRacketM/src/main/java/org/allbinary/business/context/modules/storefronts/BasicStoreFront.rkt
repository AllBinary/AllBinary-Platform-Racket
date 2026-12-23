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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "./BasicStoreFrontInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../../org/allbinary/logic/string/tokens/Tokenizer.rkt" (Tokenizer.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getTestHtmlPath_0 URLGLOBALS.jm_isTestingMode_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicStoreFrontInterface.rkt"))

(define BasicStoreFront%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefronts.BasicStoreFront")
    (field [f_name JR.null])
    (field [f_userName JR.null])
    (field [f_basketName JR.null])
    (field [f_homeHostName JR.null])
    (field [f_homeHostNamePath JR.null])
    (field [f_hostName JR.null])
    (field [f_hostNamePath JR.null])
    (field [f_testHomeHostName JR.null])
    (field [f_testHomeHostNamePath JR.null])
    (field [f_testHostName JR.null])
    (field [f_testHostNamePath JR.null])
    (field [f_imagePath JR.null])
    (field [f_staticPath JR.null])
    (field [f_categoryPath JR.null])
    (field [f_inventoryControl JR.null])
    (field [f_subStores JR.null])
    (field [f_tagLocation JR.null])
    (field [f_packageLocation JR.null])
    (field [f_ftp JR.null])
    (field [f_ftpPath JR.null])
    (field [f_ftpUserName JR.null])
    (field [f_ftpPassword JR.null])
    (field [f_testFtp JR.null])
    (field [f_testFtpPath JR.null])
    (field [f_testFtpUserName JR.null])
    (field [f_testFtpPassword JR.null])
    (field [f_timeCreated JR.null])
    (field [f_lastModified JR.null])
    (define/public (jm_getTestHtmlPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (JR.str (URLGLOBALS.jm_getTestHtmlPath_0)) (JR.send this jm_getCurrentHostNamePath_0))))))
    (define/public (jm_getCurrentHostName_0)
    (let ([_location JR.null])
      (let/ec jreturn
        (set! _location JR.null)
        (if (URLGLOBALS.jm_isTestingMode_0)
            (begin
            (set! _location (JR.send this jm_getTestHostName_0)))
            (begin
            (set! _location (JR.send this jm_getHostName_0))))
        (jreturn _location))))
    (define/public (jm_getCurrentHostNamePath_0)
    (let ([_location JR.null])
      (let/ec jreturn
        (set! _location JR.null)
        (if (URLGLOBALS.jm_isTestingMode_0)
            (begin
            (set! _location (JR.send this jm_getTestHostNamePath_0)))
            (begin
            (set! _location (JR.send this jm_getHostNamePath_0))))
        (jreturn _location))))
    (define/public (jm_getCurrentHomeHostName_0)
    (let ([_location JR.null])
      (let/ec jreturn
        (set! _location JR.null)
        (if (URLGLOBALS.jm_isTestingMode_0)
            (begin
            (set! _location (JR.send this jm_getTestHomeHostName_0)))
            (begin
            (set! _location (JR.send this jm_getHomeHostName_0))))
        (jreturn _location))))
    (define/public (jm_getCurrentHomeHostNamePath_0)
    (let ([_location JR.null])
      (let/ec jreturn
        (set! _location JR.null)
        (if (URLGLOBALS.jm_isTestingMode_0)
            (begin
            (set! _location (JR.send this jm_getTestHomeHostNamePath_0)))
            (begin
            (set! _location (JR.send this jm_getHomeHostNamePath_0))))
        (jreturn _location))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_getBasketName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basketName this)))))
    (define/public (jm_getHomeHostName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_homeHostName this)))))
    (define/public (jm_getHomeHostNamePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_homeHostNamePath this)))))
    (define/public (jm_getHostName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hostName this)))))
    (define/public (jm_getHostNamePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hostNamePath this)))))
    (define/public (jm_getTestHomeHostName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testHomeHostName this)))))
    (define/public (jm_getTestHomeHostNamePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testHomeHostNamePath this)))))
    (define/public (jm_getTestHostName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testHostName this)))))
    (define/public (jm_getTestHostNamePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testHostNamePath this)))))
    (define/public (jm_getStaticPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_staticPath this)))))
    (define/public (jm_getCategoryPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_categoryPath this)))))
    (define/public (jm_getInventoryControl_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inventoryControl this)))))
    (define/public (jm_getSubStores_0)
    (let ([_tokenizer JR.null][_subStoreVector JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _tokenizer (Tokenizer.jnew_1 (JR.get-field f_SEMICOLON (CommonSeps.jm_getInstance_0))))
            (set! _subStoreVector (JR.send _tokenizer jm_getTokensFromString_2 (JR.get-field f_subStores this) (BasicArrayListD.jnew_0)))
            (jreturn _subStoreVector)))))
    (define/public (jm_getTagLocation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tagLocation this)))))
    (define/public (jm_getPackageLocation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_packageLocation this)))))
    (define/public (jm_getFtp_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftp this)))))
    (define/public (jm_getFtpUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpUserName this)))))
    (define/public (jm_getFtpPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpPassword this)))))
    (define/public (jm_getTestFtp_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testFtp this)))))
    (define/public (jm_getTestFtpUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testFtpUserName this)))))
    (define/public (jm_getTestFtpPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testFtpPassword this)))))
    (define/public (jm_getFtpPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpPath this)))))
    (define/public (jm_getTestFtpPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testFtpPath this)))))
    (define/public (jm_getTimeCreated_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeCreated this)))))
    (define/public (jm_getLastModified_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastModified this)))))))
(define (BasicStoreFront.jclassValue) BasicStoreFront%)
(JR.registerType "BasicStoreFront" BasicStoreFront%)

(define (BasicStoreFront.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (BasicStoreFront.jnew_0)
  (define this (new BasicStoreFront% [jclass "BasicStoreFront"]))
  (BasicStoreFront.jinit_0 this)
  this)

(define (BasicStoreFront.jinit_1 this _storeHashMap)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_storeFrontData JR.null])
      (let/ec jreturn
        (set! _storeFrontData (StoreFrontData.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _storeHashMap jm_get_1 (JR.get-field f_NAME _storeFrontData)))
        (JR.set-field! f_userName this (JR.send _storeHashMap jm_get_1 (UserData.jstatic_USERNAME)))
        (JR.set-field! f_basketName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_NAME _storeFrontData)))
        (JR.set-field! f_homeHostName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_HOMEHOSTNAME _storeFrontData)))
        (JR.set-field! f_homeHostNamePath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_HOMEHOSTNAMEPATH _storeFrontData)))
        (JR.set-field! f_hostName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_HOSTNAME _storeFrontData)))
        (JR.set-field! f_hostNamePath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_HOSTNAMEPATH _storeFrontData)))
        (JR.set-field! f_testHomeHostName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTHOMEHOSTNAME _storeFrontData)))
        (JR.set-field! f_testHomeHostNamePath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTHOMEHOSTNAMEPATH _storeFrontData)))
        (JR.set-field! f_testHostName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTHOSTNAME _storeFrontData)))
        (JR.set-field! f_testHostNamePath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTHOSTNAMEPATH _storeFrontData)))
        (JR.set-field! f_imagePath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_IMAGEPATH _storeFrontData)))
        (JR.set-field! f_staticPath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_STATICPATH _storeFrontData)))
        (JR.set-field! f_categoryPath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_CATEGORYPATH _storeFrontData)))
        (JR.set-field! f_inventoryControl this (JR.send _storeHashMap jm_get_1 (JR.get-field f_INVENTORYCONTROL _storeFrontData)))
        (JR.set-field! f_subStores this (JR.send _storeHashMap jm_get_1 (JR.get-field f_SUBSTORES _storeFrontData)))
        (JR.set-field! f_tagLocation this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TAGLOCATION _storeFrontData)))
        (JR.set-field! f_packageLocation this (JR.send _storeHashMap jm_get_1 (JR.get-field f_PACKAGELOCATION _storeFrontData)))
        (JR.set-field! f_ftp this (JR.send _storeHashMap jm_get_1 (JR.get-field f_FTP _storeFrontData)))
        (JR.set-field! f_ftpPath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_FTPPATH _storeFrontData)))
        (JR.set-field! f_ftpUserName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_FTPUSERNAME _storeFrontData)))
        (JR.set-field! f_ftpPassword this (JR.send _storeHashMap jm_get_1 (JR.get-field f_FTPPASSWORD _storeFrontData)))
        (JR.set-field! f_testFtp this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTFTP _storeFrontData)))
        (JR.set-field! f_testFtpPath this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTFTPPATH _storeFrontData)))
        (JR.set-field! f_testFtpUserName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTFTPUSERNAME _storeFrontData)))
        (JR.set-field! f_testFtpPassword this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTFTPPASSWORD _storeFrontData)))
        (JR.set-field! f_timeCreated this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))))
        (JR.set-field! f_lastModified this (JR.send _storeHashMap jm_get_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)))))))
(define (BasicStoreFront.jnew_1 _storeHashMap)
  (define this (new BasicStoreFront% [jclass "BasicStoreFront"]))
  (BasicStoreFront.jinit_1 this _storeHashMap)
  this)



