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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt"
  "./TitleView.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TitleData.rkt" (TitleData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TitleView.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))

(define TitleNotRequiredValidation%
  (class TitleView%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation")
    (define/public (jm_isValid_0)
    (let ([_valid JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (set! _valid #t)
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidNotRequired_3 (JR.send this jm_getTitle_0) 0 (JR.get-field f_MAXLEN (TitleData.jm_getInstance_0))))
                (begin
                (set! _valid #f)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Title: ")
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTitle_0))
                (JR.send _stringBuffer jm_append_1 "End: ")
                (JR.send _stringBuffer jm_appendboolean_1 _valid)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn _valid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Title is not valid.")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (TitleNotRequiredValidation.jclassValue) TitleNotRequiredValidation%)
(JR.registerType "TitleNotRequiredValidation" TitleNotRequiredValidation%)

(JR.registerClass! TitleNotRequiredValidation% TitleView% #f)

(define (TitleNotRequiredValidation.jinit_0 this)
  (TitleView.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (TitleNotRequiredValidation.jnew_0)
  (JR.clinitChain TitleView%)
  (define this (new TitleNotRequiredValidation% [jclass "TitleNotRequiredValidation"]))
  (TitleNotRequiredValidation.jinit_0 this)
  this)

(define (TitleNotRequiredValidation.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
  (TitleView.jinit_1 this _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)))) jp1)]
        [else
         ((lambda (_hashMap)
  (TitleView.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)))) jp1)]))

(define (TitleNotRequiredValidation.jnew_1 jp1)
  (JR.clinitChain TitleView%)
  (define this (new TitleNotRequiredValidation% [jclass "TitleNotRequiredValidation"]))
  (TitleNotRequiredValidation.jinit_1 this jp1)
  this)



