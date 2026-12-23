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
(lazy-require ["../../admin/taghelpers/InitHelperFactory.rkt" (InitHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define InitTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.InitTag")))
(define (InitTag.jclassValue) InitTag%)
(JR.registerType "InitTag" InitTag%)

(JR.registerClass! InitTag% TableTag% #f)

(define (InitTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (InitHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (InitHelperFactory.jnew_0)))))
(define (InitTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new InitTag% [jclass "InitTag"]))
  (InitTag.jinit_0 this)
  this)



