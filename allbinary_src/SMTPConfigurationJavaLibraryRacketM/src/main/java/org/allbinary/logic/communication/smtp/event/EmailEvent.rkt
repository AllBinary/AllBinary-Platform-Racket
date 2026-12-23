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
;; package org.allbinary.logic.communication.smtp.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/EventObject.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define EmailEvent%
  (class EventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.event.EmailEvent")
    (field [f_emailInfo JR.null])
    (field [f_userEmailEventNameData JR.null])
    (field [f_attempts 0])
    (define/public (jm_getEmailInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_emailInfo this)))))
    (define/public (jm_getAttempts_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_attempts this)))))
    (define/public (jm_setAttempts_1 _attempts)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_attempts this _attempts))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "EmailEvent Log: \n")
        (JR.send _stringBuffer jm_append_1 "Event Name: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_userEmailEventNameData this) jm_toString_0))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getEmailInfo_0) jm_toString_0))
        (JR.send _stringBuffer jm_append_1 "\nNumber of Attempts: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getAttempts_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (EmailEvent.jclassValue) EmailEvent%)
(JR.registerType "EmailEvent" EmailEvent%)

(define (EmailEvent.jinit_4 this _emailEventHandler _userEmailEventNameData _emailInfo _attempts)
  (JR.superInit this 'jsuper_1 _emailEventHandler)
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_userEmailEventNameData this _userEmailEventNameData)
        (JR.set-field! f_emailInfo this _emailInfo))))
(define (EmailEvent.jnew_4 _emailEventHandler _userEmailEventNameData _emailInfo _attempts)
  (define this (new EmailEvent% [jclass "EmailEvent"]))
  (EmailEvent.jinit_4 this _emailEventHandler _userEmailEventNameData _emailInfo _attempts)
  this)



