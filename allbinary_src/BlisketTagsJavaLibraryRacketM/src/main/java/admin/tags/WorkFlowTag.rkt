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
(lazy-require ["../../admin/taghelpers/WorkFlowHelperFactory.rkt" (WorkFlowHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define WorkFlowTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.WorkFlowTag")))
(define (WorkFlowTag.jclassValue) WorkFlowTag%)
(JR.registerType "WorkFlowTag" WorkFlowTag%)

(JR.registerClass! WorkFlowTag% TableTag% #f)

(define (WorkFlowTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (WorkFlowHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (WorkFlowHelperFactory.jnew_0)))))
(define (WorkFlowTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new WorkFlowTag% [jclass "WorkFlowTag"]))
  (WorkFlowTag.jinit_0 this)
  this)



