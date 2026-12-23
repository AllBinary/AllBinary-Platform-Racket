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
;; package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoData.rkt" (LogoData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoValidation.rkt" (LogoValidation.jnew_0 LogoValidation.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.rkt" (TitleData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleValidation.rkt" (TitleValidation.jnew_0 TitleValidation.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./HeadingData.rkt" (HeadingData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define HeadingValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation")
    (field [f_logUtil JR.null])
    (field [f_title JR.null])
    (field [f_logo JR.null])
    (define/public (jm_getFormData_1 _hashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_title this (TitleValidation.jnew_1 _hashMap))
        (JR.set-field! f_logo this (LogoValidation.jnew_1 _hashMap)))))
    (define/override (jm_isValid_0)
    (let ([_valid JR.null][_titleValid JR.null][_logoValid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (set! _titleValid #t)
            (set! _logoValid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (when (not (JR.valueCall (JR.send (JR.get-field f_title this) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (set! _titleValid #f)))
            (if (not (JR.valueCall (JR.send (JR.get-field f_logo this) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (set! _logoValid #f))
                (begin
                (JR.send (JR.get-field f_logo this) jm_processLogoFile_0)))
            (when (and (not _titleValid) (not _logoValid))
                (begin
                (set! _valid #f)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HeadingValidation: " (JR.str _valid)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn _valid)))))
    (define/override (jm_validationInfo_0)
    (let ([_valid JR.null][_titleValid JR.null][_logoValid JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _valid #t)
            (set! _titleValid #t)
            (set! _logoValid #t)
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (not (JR.valueCall (JR.send (JR.get-field f_title this) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (set! _titleValid #f)))
            (when (not (JR.valueCall (JR.send (JR.get-field f_logo this) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (set! _logoValid #f)))
            (when (and (not _titleValid) (not _logoValid))
                (begin
                (set! _valid #f)))
            (when (not _valid)
                (begin
                (JR.send _stringBuffer jm_append_1 "Include a title and/or logo for the header.")))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/override (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (HeadingData.jstatic_NAME)))
        (JR.send _node jm_appendChild_1 (JR.send (JR.get-field f_logo this) jm_toXmlNode_1 _document))
        (JR.send _node jm_appendChild_1 (JR.send (JR.get-field f_title this) jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (HeadingValidation.jclassValue) HeadingValidation%)
(JR.registerType "HeadingValidation" HeadingValidation%)

(JR.registerClass! HeadingValidation% Validation% #f)

(define (HeadingValidation.jinit_0 this)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_title this (TitleValidation.jnew_0))
        (JR.set-field! f_logo this (LogoValidation.jnew_0)))))
(define (HeadingValidation.jnew_0)
  (JR.clinitChain Validation%)
  (define this (new HeadingValidation% [jclass "HeadingValidation"]))
  (HeadingValidation.jinit_0 this)
  this)

(define (HeadingValidation.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Document"))
         ((lambda (_document)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_headingNodeList JR.null][_titleNode JR.null][_logoNode JR.null])
      (let/ec jreturn
        (set! _headingNodeList (JR.send _document jm_getElementsByTagName_1 (HeadingData.jstatic_NAME)))
        (set! _titleNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (TitleData.jm_getInstance_0)) (JR.send (JR.send _headingNodeList jm_item_1 0) jm_getChildNodes_0)))
        (set! _logoNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (LogoData.jm_getInstance_0)) (JR.send (JR.send _headingNodeList jm_item_1 0) jm_getChildNodes_0)))
        (JR.set-field! f_title this (TitleValidation.jnew_1 _titleNode))
        (JR.set-field! f_logo this (LogoValidation.jnew_1 _logoNode))))) jp1)]
        [else
         ((lambda (_hashMap)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_getFormData_1 _hashMap)))) jp1)]))

(define (HeadingValidation.jnew_1 jp1)
  (JR.clinitChain Validation%)
  (define this (new HeadingValidation% [jclass "HeadingValidation"]))
  (HeadingValidation.jinit_1 this jp1)
  this)



