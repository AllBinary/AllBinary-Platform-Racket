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
;; package org.allbinary.logic.control.workflow

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define WorkFlowData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.WorkFlowData")
    (field [f_WORKFLOWS JR.null])
    (field [f_WORKFLOW JR.null])
    (field [f_NAME JR.null])
    (field [f_DATA JR.null])))
(define (WorkFlowData.jclassValue) WorkFlowData%)
(JR.registerType "WorkFlowData" WorkFlowData%)

(define WorkFlowData.jcell_instance 'jnone)
(define (WorkFlowData.jstatic_instance)
  (when (eq? WorkFlowData.jcell_instance 'jnone) (set! WorkFlowData.jcell_instance (WorkFlowData.jnew_0)))
  WorkFlowData.jcell_instance)
(define (WorkFlowData.jsetstatic_instance value) (set! WorkFlowData.jcell_instance value))

(define (WorkFlowData.jinit_0 this)
    (set-field! f_WORKFLOWS this "WORKFLOWS")
    (set-field! f_WORKFLOW this "WORKFLOW")
    (set-field! f_NAME this "WORKFLOW_NAME")
    (set-field! f_DATA this "WORKFLOW_DATA")
    (let ()
      (let/ec jreturn (void))))
(define (WorkFlowData.jnew_0)
  (define this (new WorkFlowData% [jclass "WorkFlowData"]))
  (WorkFlowData.jinit_0 this)
  this)

(define (WorkFlowData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (WorkFlowData.jstatic_instance)))))



