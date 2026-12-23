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
;; package org.allbinary.business.init.db

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DbConnectionInfo.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(provide (all-defined-out))
(provide (all-from-out "./DbConnectionInfo.rkt"))

;import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
(define DbInitInfo%
  (class DbConnectionInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.DbInitInfo")
    (define/override (jm_getUrl_0)
    (let ([_url JR.null])
      (let/ec jreturn
        (set! _url (super jm_getUrl_0))
        (PreLogUtil.jm_put_3 (JR.concat "Url: " _url) this "getUrl")
        (jreturn _url))))
    (define/public (jm_write_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_load_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setHasRead_1 _value)
    (let ()
      (let/ec jreturn (void))))))
(define (DbInitInfo.jclassValue) DbInitInfo%)
(JR.registerType "DbInitInfo" DbInitInfo%)

(JR.registerClass! DbInitInfo% DbConnectionInfo% #f)

(define (DbInitInfo.jinit_2 this _initFileName _read)
  (DbConnectionInfo.jinit_0 this)
    (let ()
      (let/ec jreturn
        (void))))
(define (DbInitInfo.jnew_2 _initFileName _read)
  (JR.clinitChain DbConnectionInfo%)
  (define this (new DbInitInfo% [jclass "DbInitInfo"]))
  (DbInitInfo.jinit_2 this _initFileName _read)
  this)



