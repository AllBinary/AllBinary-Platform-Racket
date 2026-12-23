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
(lazy-require ["../../admin/taghelpers/AdminConfigurationHelperFactory.rkt" (AdminConfigurationHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/AdminConfigurationRequestHelperFactory.rkt" (AdminConfigurationRequestHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define AdminConfigurationTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.AdminConfigurationTag")))
(define (AdminConfigurationTag.jclassValue) AdminConfigurationTag%)
(JR.registerType "AdminConfigurationTag" AdminConfigurationTag%)

(JR.registerClass! AdminConfigurationTag% TableTag% #f)

(define (AdminConfigurationTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (AdminConfigurationHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (AdminConfigurationRequestHelperFactory.jnew_0)))))
(define (AdminConfigurationTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new AdminConfigurationTag% [jclass "AdminConfigurationTag"]))
  (AdminConfigurationTag.jinit_0 this)
  this)



