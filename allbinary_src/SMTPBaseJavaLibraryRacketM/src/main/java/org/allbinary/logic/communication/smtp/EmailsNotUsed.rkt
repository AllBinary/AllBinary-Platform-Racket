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
;; package org.allbinary.logic.communication.smtp

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/BasicErrorNodeUtil.rkt" (BasicErrorNodeUtil.jm_get_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./EmailData.rkt" (EmailData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define EmailsNotUsed%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.EmailsNotUsed")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_emailInfoVector JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_size JR.null][_email JR.null][_emailNode JR.null][_index JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toXmlNode()" _e)))
            (set! _error "Error Processing Order.  Please contact us if error persists.<p/>")
            (jreturn (BasicErrorNodeUtil.jm_get_2 _document _error))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENT (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "toXmlNode")))
            (set! _node (JR.send _document jm_createElement_1 (EmailData.jstatic_NAME)))
            (set! _size (JR.send (JR.get-field f_emailInfoVector this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _email (JR.send (JR.get-field f_emailInfoVector this) jm_get_1 _index))
                (set! _emailNode (JR.send _email jm_toXmlNode_1 _document))
                (when (not (JR.null? _emailNode))
                    (begin
                    (JR.send _node jm_appendChild_1 _emailNode))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENT (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this "toXmlNode()")))
            (jreturn _node)))))))
(define (EmailsNotUsed.jclassValue) EmailsNotUsed%)
(JR.registerType "EmailsNotUsed" EmailsNotUsed%)

(define (EmailsNotUsed.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_emailInfoVector this (BasicArrayListD.jnew_0)))))
(define (EmailsNotUsed.jnew_0)
  (define this (new EmailsNotUsed% [jclass "EmailsNotUsed"]))
  (EmailsNotUsed.jinit_0 this)
  this)



