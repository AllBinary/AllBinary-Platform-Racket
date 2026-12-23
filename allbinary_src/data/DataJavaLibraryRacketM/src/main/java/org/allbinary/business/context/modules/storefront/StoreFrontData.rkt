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
;; package org.allbinary.business.context.modules.storefront

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StoreFrontData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.StoreFrontData")
    (field [f_CANCEL JR.null])
    (field [f_SELECT JR.null])
    (field [f_INSTALL JR.null])
    (field [f_INSTALL_COMPLETE JR.null])
    (field [f_NAME JR.null])
    (field [f_CURRENTHOSTNAME JR.null])
    (field [f_CURRENTHOSTNAMEPATH JR.null])
    (field [f_CURRENTHOMEHOSTNAME JR.null])
    (field [f_CURRENTHOMEHOSTNAMEPATH JR.null])
    (field [f_HOMEHOSTNAME JR.null])
    (field [f_HOMEHOSTNAMEPATH JR.null])
    (field [f_HOSTNAME JR.null])
    (field [f_HOSTNAMEPATH JR.null])
    (field [f_TESTHOMEHOSTNAME JR.null])
    (field [f_TESTHOMEHOSTNAMEPATH JR.null])
    (field [f_TESTHOSTNAME JR.null])
    (field [f_TESTHOSTNAMEPATH JR.null])
    (field [f_IMAGEPATH JR.null])
    (field [f_STATICPATH JR.null])
    (field [f_CATEGORYPATH JR.null])
    (field [f_INVENTORYCONTROL JR.null])
    (field [f_CONFIGURATION JR.null])
    (field [f_SUBSTORES JR.null])
    (field [f_TAGLOCATION JR.null])
    (field [f_PACKAGELOCATION JR.null])
    (field [f_FTP JR.null])
    (field [f_FTPPATH JR.null])
    (field [f_FTPUSERNAME JR.null])
    (field [f_FTPPASSWORD JR.null])
    (field [f_TESTFTP JR.null])
    (field [f_TESTFTPPATH JR.null])
    (field [f_TESTFTPUSERNAME JR.null])
    (field [f_TESTFTPPASSWORD JR.null])
    (field [f_SELECTSTORENAME JR.null])))
(define (StoreFrontData.jclassValue) StoreFrontData%)
(JR.registerType "StoreFrontData" StoreFrontData%)

(define StoreFrontData.jcell_instance 'jnone)
(define (StoreFrontData.jstatic_instance)
  (when (eq? StoreFrontData.jcell_instance 'jnone) (set! StoreFrontData.jcell_instance (StoreFrontData.jnew_0)))
  StoreFrontData.jcell_instance)
(define (StoreFrontData.jsetstatic_instance value) (set! StoreFrontData.jcell_instance value))

(define (StoreFrontData.jinit_0 this)
    (set-field! f_CANCEL this "Cancel Store Front")
    (set-field! f_SELECT this "Select Store Front")
    (set-field! f_INSTALL this "Install Store Front")
    (set-field! f_INSTALL_COMPLETE this "Install Store Front Complete")
    (set-field! f_NAME this "STOREFRONT_NAME")
    (set-field! f_CURRENTHOSTNAME this "STOREFRONT_CURRENTHOSTNAME")
    (set-field! f_CURRENTHOSTNAMEPATH this "STOREFRONT_CURRENTHOSTNAMEPATH")
    (set-field! f_CURRENTHOMEHOSTNAME this "STOREFRONT_CURRENTHOMEHOSTNAME")
    (set-field! f_CURRENTHOMEHOSTNAMEPATH this "STOREFRONT_CURRENTHOMEHOSTNAMEPATH")
    (set-field! f_HOMEHOSTNAME this "STOREFRONT_HOMEHOSTNAME")
    (set-field! f_HOMEHOSTNAMEPATH this "STOREFRONT_HOMEHOSTNAMEPATH")
    (set-field! f_HOSTNAME this "STOREFRONT_HOSTNAME")
    (set-field! f_HOSTNAMEPATH this "STOREFRONT_HOSTNAMEPATH")
    (set-field! f_TESTHOMEHOSTNAME this "STOREFRONT_TESTHOMEHOSTNAME")
    (set-field! f_TESTHOMEHOSTNAMEPATH this "STOREFRONT_TESTHOMEHOSTNAMEPATH")
    (set-field! f_TESTHOSTNAME this "STOREFRONT_TESTHOSTNAME")
    (set-field! f_TESTHOSTNAMEPATH this "STOREFRONT_TESTHOSTNAMEPATH")
    (set-field! f_IMAGEPATH this "STOREFRONT_IMAGEPATH")
    (set-field! f_STATICPATH this "STOREFRONT_STATICPATH")
    (set-field! f_CATEGORYPATH this "STOREFRONT_CATEGORYPATH")
    (set-field! f_INVENTORYCONTROL this "STOREFRONT_INVENTORYCONTROL")
    (set-field! f_CONFIGURATION this "STOREFRONT_CONFIGURATION")
    (set-field! f_SUBSTORES this "STOREFRONT_SUBSTORES")
    (set-field! f_TAGLOCATION this "STOREFRONT_TAGLOCATION")
    (set-field! f_PACKAGELOCATION this "STOREFRONT_PACKAGELOCATION")
    (set-field! f_FTP this "STOREFRONT_FTP")
    (set-field! f_FTPPATH this "STOREFRONT_FTPPATH")
    (set-field! f_FTPUSERNAME this "STOREFRONT_FTPUSERNAME")
    (set-field! f_FTPPASSWORD this "STOREFRONT_FTPPASSWORD")
    (set-field! f_TESTFTP this "STOREFRONT_TESTFTP")
    (set-field! f_TESTFTPPATH this "STOREFRONT_TESTFTPPATH")
    (set-field! f_TESTFTPUSERNAME this "STOREFRONT_TESTFTPUSERNAME")
    (set-field! f_TESTFTPPASSWORD this "STOREFRONT_TESTFTPPASSWORD")
    (set-field! f_SELECTSTORENAME this "STOREFRONT_SELECTSTORENAME")
  (void))
(define (StoreFrontData.jnew_0)
  (define this (new StoreFrontData% [jclass "StoreFrontData"]))
  (StoreFrontData.jinit_0 this)
  this)

(define (StoreFrontData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontData.jstatic_instance)))))



