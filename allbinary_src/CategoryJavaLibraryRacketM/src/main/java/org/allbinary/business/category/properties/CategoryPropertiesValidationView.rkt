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
;; package org.allbinary.business.category.properties

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"
  "../../../../../java/lang/Boolean.rkt"
  "./CategoryPropertiesView.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryPropertiesView.rkt"))
(provide (all-from-out "../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))

(define CategoryPropertiesValidationView%
  (class CategoryPropertiesView%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.CategoryPropertiesValidationView")
    (field [f_logUtil JR.null])
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_isValid_0)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation info error" this "validationInfo()" _e)))
            (jreturn "Error Validating Data")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_categoryPropertiesInterface this) jm_validationInfo_0))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (CategoryPropertiesValidationView.jclassValue) CategoryPropertiesValidationView%)
(JR.registerType "CategoryPropertiesValidationView" CategoryPropertiesValidationView%)

(JR.registerClass! CategoryPropertiesValidationView% CategoryPropertiesView% #f)

(define (CategoryPropertiesValidationView.jinit_1 this _categoryPropertiesInterface)
  (CategoryPropertiesView.jinit_1 this _categoryPropertiesInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (CategoryPropertiesValidationView.jnew_1 _categoryPropertiesInterface)
  (JR.clinitChain CategoryPropertiesView%)
  (define this (new CategoryPropertiesValidationView% [jclass "CategoryPropertiesValidationView"]))
  (CategoryPropertiesValidationView.jinit_1 this _categoryPropertiesInterface)
  this)



