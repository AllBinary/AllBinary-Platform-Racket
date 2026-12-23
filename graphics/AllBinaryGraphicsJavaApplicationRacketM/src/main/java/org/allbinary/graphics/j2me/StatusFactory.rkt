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
;; package org.allbinary.graphics.j2me

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./MyFrame.rkt" (MyFrame.jstatic_statusJLabel)])
(provide (all-defined-out))

(define StatusFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.StatusFactory")
    (field [f_logUtil JR.null])
    (field [f_SETSTATUS JR.null])
    (field [f_STATUS_LABEL JR.null])
    (define/public (jm_setStatusNoLog_1 _status)
    (let ()
      (let/ec jreturn
        (JR.send (MyFrame.jstatic_statusJLabel) jm_setText_1 _status))))
    (define/public (jm_setStatus_1 _status)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setStatusNoLog_1 _status)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_STATUS_LABEL this) _status) this (JR.get-field f_SETSTATUS this)))))))
(define (StatusFactory.jclassValue) StatusFactory%)
(JR.registerType "StatusFactory" StatusFactory%)

(define StatusFactory.jcell_instance 'jnone)
(define (StatusFactory.jstatic_instance)
  (when (eq? StatusFactory.jcell_instance 'jnone) (set! StatusFactory.jcell_instance (StatusFactory.jnew_0)))
  StatusFactory.jcell_instance)
(define (StatusFactory.jsetstatic_instance value) (set! StatusFactory.jcell_instance value))

(define (StatusFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_SETSTATUS this "setStatus")
    (set-field! f_STATUS_LABEL this "Status: ")
  (void))
(define (StatusFactory.jnew_0)
  (define this (new StatusFactory% [jclass "StatusFactory"]))
  (StatusFactory.jinit_0 this)
  this)

(define (StatusFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StatusFactory.jstatic_instance)))))



