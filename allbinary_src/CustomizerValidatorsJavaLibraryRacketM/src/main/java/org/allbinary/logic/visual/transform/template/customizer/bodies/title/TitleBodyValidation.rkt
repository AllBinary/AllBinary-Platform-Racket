#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 leIIgal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.transform.template.customizer.bodies.title

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomData.rkt" (DomData.jstatic_VALUE)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/sql/AbSqlData.rkt" (AbSqlData.jstatic_MAXBLOB)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData.rkt" (BodyData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.rkt" (TitleData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleNotRequiredValidation.rkt" (TitleNotRequiredValidation.jnew_0 TitleNotRequiredValidation.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define TitleBodyValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation")
    (field [f_logUtil JR.null])
    (field [f_body JR.null])
    (field [f_titleValidation JR.null])
    (define/public (jm_getFormData_1 _hashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_body this (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (BodyData.jm_getInstance_0))))
        (JR.set-field! f_titleValidation this (TitleNotRequiredValidation.jnew_1 _hashMap)))))
    (define/override (jm_isValid_0)
    (let ([_isValid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _isValid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "TitleBodyValidation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidNotRequired_3 (JR.get-field f_body this) (JR.get-field f_MIN (BodyData.jm_getInstance_0)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (set! _isValid #f)))
            (when (not (JR.valueCall (JR.send (JR.get-field f_titleValidation this) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (set! _isValid #f)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TitleBodyValidation: " (JR.str _isValid)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn _isValid)))))
    (define/override (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (begin
                (JR.send _stringBuffer jm_append_1 "Error: Data submitted is < ")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MIN (BodyData.jm_getInstance_0)))
                (JR.send _stringBuffer jm_append_1 " or > ")
                (JR.send _stringBuffer jm_appendint_1 (AbSqlData.jstatic_MAXBLOB)))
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
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Title Body: " (JR.get-field f_body this)) this "toXmlNode(document)")))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (BodyData.jm_getInstance_0)) (JR.get-field f_body this)))
        (JR.send _node jm_appendChild_1 (JR.send (JR.get-field f_titleValidation this) jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (TitleBodyValidation.jclassValue) TitleBodyValidation%)
(JR.registerType "TitleBodyValidation" TitleBodyValidation%)

(JR.registerClass! TitleBodyValidation% Validation% #f)

(define (TitleBodyValidation.jinit_0 this)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_stringUtil JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.set-field! f_body this (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.set-field! f_titleValidation this (TitleNotRequiredValidation.jnew_0)))))
(define (TitleBodyValidation.jnew_0)
  (JR.clinitChain Validation%)
  (define this (new TitleBodyValidation% [jclass "TitleBodyValidation"]))
  (TitleBodyValidation.jinit_0 this)
  this)

(define (TitleBodyValidation.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Document"))
         ((lambda (_document)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_nodeList JR.null][_aBodyNode JR.null][_aBodyValueNode JR.null][_titleNode JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this "Constructor(document)")))
        (set! _nodeList (JR.send _document jm_getElementsByTagName_1 (JR.get-field f_NAME (BodyData.jm_getInstance_0))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _aBodyNode (JR.send _nodeList jm_item_1 _index))
            (set! _aBodyValueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (JR.send _aBodyNode jm_getChildNodes_0)))
            (JR.set-field! f_body this (DomNodeHelper.jm_getTextNodeValue_1 _aBodyValueNode))
            (set! _titleNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (TitleData.jm_getInstance_0)) (JR.send _aBodyNode jm_getChildNodes_0)))
            (JR.set-field! f_titleValidation this (TitleNotRequiredValidation.jnew_1 _titleNode))
            (when (> _index 1)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "To Many Body Nodes" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))))) jp1)]
        [else
         ((lambda (_hashMap)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "Constructor(hashmap)")))
        (JR.send this jm_getFormData_1 _hashMap)))) jp1)]))

(define (TitleBodyValidation.jnew_1 jp1)
  (JR.clinitChain Validation%)
  (define this (new TitleBodyValidation% [jclass "TitleBodyValidation"]))
  (TitleBodyValidation.jinit_1 this jp1)
  this)



