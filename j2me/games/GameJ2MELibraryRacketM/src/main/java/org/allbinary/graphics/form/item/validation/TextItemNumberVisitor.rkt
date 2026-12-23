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
;; package org.allbinary.graphics.form.item.validation

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/visitor/Visitor.rkt")
(lazy-require ["../../../../../../org/allbinary/game/input/TextNotificationUtil.rkt" (TextNotificationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/visitor/Visitor.rkt"))

(define TextItemNumberVisitor%
  (class Visitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.validation.TextItemNumberVisitor")
    (field [f_logUtil JR.null])
    (define/override (jm_visit_1 _anyType)
    (let ([_value JR.null][_stringValidationUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _value _anyType)
        (if (< (string-length _value) 2)
            (begin
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (JR.send _stringValidationUtil jm_isNumber_1 _value)
                (begin
                (jreturn (JR.get-field f_TRUE (BooleanFactory.jm_getInstance_0))))
                (begin
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (set! _commonStrings (CommonStrings.jm_getInstance_0))
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_VISIT _commonStrings) _e)))])
                    (JR.send (TextNotificationUtil.jm_getInstance_0) jm_fireError_1 "Numbers Only"))
                (jreturn (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))))
            (begin
            (jreturn (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))))))))
(define (TextItemNumberVisitor.jclassValue) TextItemNumberVisitor%)
(JR.registerType "TextItemNumberVisitor" TextItemNumberVisitor%)

(JR.registerClass! TextItemNumberVisitor% Visitor% #f)

(define (TextItemNumberVisitor.jinit_0 this)
  (Visitor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TextItemNumberVisitor.jnew_0)
  (JR.clinitChain Visitor%)
  (define this (new TextItemNumberVisitor% [jclass "TextItemNumberVisitor"]))
  (TextItemNumberVisitor.jinit_0 this)
  this)



