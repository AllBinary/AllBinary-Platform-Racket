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
(lazy-require ["../../admin/taghelpers/LogHelperFactory.rkt" (LogHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define LogTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.LogTag")))
(define (LogTag.jclassValue) LogTag%)
(JR.registerType "LogTag" LogTag%)

(JR.registerClass! LogTag% TableTag% #f)

(define (LogTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (LogHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (LogHelperFactory.jnew_0)))))
(define (LogTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new LogTag% [jclass "LogTag"]))
  (LogTag.jinit_0 this)
  this)



