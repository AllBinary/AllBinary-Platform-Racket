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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/http/request/HttpRequestUtil.rkt" (HttpRequestUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/io/file/FileData.rkt" (FileData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./LogoData.rkt" (LogoData.jm_getInstance_0)])
(lazy-require ["./LogoImageFileUtil.rkt" (LogoImageFileUtil.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define LogoValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation")
    (field [f_logUtil JR.null])
    (field [f_logoFileItem JR.null])
    (field [f_logoAbPath JR.null])
    (field [f_logoFile JR.null])
    (field [f_isFile #f])
    (define/public (jm_getFormData_1 _hashMap)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (JR.set-field! f_logoFileItem this (JR.send _hashMap jm_get_1 (JR.get-field f_IMAGE (LogoData.jm_getInstance_0))))
        (JR.set-field! f_logoAbPath this (AbPath.jnew_2 (JR.send _hashMap jm_get_1 (JR.get-field f_IMAGEPATH (LogoData.jm_getInstance_0))) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (when (not (JR.null? (JR.get-field f_logoFileItem this)))
            (begin
            (JR.set-field! f_logoFile this (JR.send (HttpRequestUtil.jm_getInstance_0) jm_generateFileName_1 (JR.send (JR.get-field f_logoFileItem this) jm_getName_0)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "HashMap: ")
            (JR.send _stringBuffer jm_append_1 (JR.send _hashMap jm_toString_0))
            (JR.send _stringBuffer jm_append_1 "\nLogoFileName: ")
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_logoFile this))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "getFormData()"))))))
    (define/override (jm_isValid_0)
    (let ([_valid JR.null][_fileData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (set! _fileData (FileData.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "LogoValidation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 (JR.send (JR.get-field f_logoAbPath this) jm_toString_0) 0 512))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "logoPath is invalid: " (JR.send (JR.get-field f_logoAbPath this) jm_toString_0)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 (JR.get-field f_logoFile this) (JR.get-field f_MINLEN _fileData) (JR.get-field f_MAXLEN _fileData)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "logoFile is invalid: " (JR.get-field f_logoFile this)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (when (JR.get-field f_isFile this)
                (begin
                (when (JR.null? (JR.get-field f_logoFileItem this))
                    (begin
                    (jreturn #f)))
                (when (or (> (JR.send (JR.get-field f_logoFileItem this) jm_getSize_0) (JR.get-field f_MAXIMAGEFILESIZE _fileData)) (< (JR.send (JR.get-field f_logoFileItem this) jm_getSize_0) (JR.get-field f_MINIMAGEFILESIZE _fileData)))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Image File Is Not The Right Size. " (JR.str (JR.get-field f_MINIMAGEFILESIZE _fileData))) "< > ") (JR.str (JR.get-field f_MAXIMAGEFILESIZE _fileData))) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                    (jreturn #f)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Logo Validation: " (JR.str _valid)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn _valid)))))
    (define/override (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Logo is not valid.")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/override (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toHashMap_0)
    (let ([_stringUtil JR.null][_hashMap JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_IMAGE (LogoData.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING _stringUtil))
        (if (not (JR.null? (JR.get-field f_logoFile this)))
            (begin
            (JR.send _hashMap jm_put_2 (JR.get-field f_IMAGEPATH (LogoData.jm_getInstance_0)) (JR.send (JR.get-field f_logoAbPath this) jm_toString_0))
            (JR.send _hashMap jm_put_2 (JR.get-field f_IMAGEFILENAME (LogoData.jm_getInstance_0)) (JR.get-field f_logoFile this)))
            (begin
            (JR.send _hashMap jm_put_2 (JR.get-field f_IMAGEPATH (LogoData.jm_getInstance_0)) JR.null)
            (JR.send _hashMap jm_put_2 (JR.get-field f_IMAGEFILENAME (LogoData.jm_getInstance_0)) (JR.get-field f_logoFile this))))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send this jm_toHashMap_0))
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (LogoData.jm_getInstance_0)) _hashMap)))))
    (define/public (jm_processLogoFile_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Processing logoFile: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_logoAbPath this) jm_toString_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_logoFile this))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "processLogoFile()")))
        (JR.send (LogoImageFileUtil.jnew_2 (JR.get-field f_logoAbPath this) (JR.get-field f_logoFile this)) jm_saveFiles_1 (JR.get-field f_logoFileItem this)))))))
(define (LogoValidation.jclassValue) LogoValidation%)
(JR.registerType "LogoValidation" LogoValidation%)

(JR.registerClass! LogoValidation% Validation% #f)

(define (LogoValidation.jinit_0 this)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isFile this #f)
        (JR.set-field! f_logoAbPath this JR.null)
        (JR.set-field! f_logoFile this JR.null))))
(define (LogoValidation.jnew_0)
  (JR.clinitChain Validation%)
  (define this (new LogoValidation% [jclass "LogoValidation"]))
  (LogoValidation.jinit_0 this)
  this)

(define (LogoValidation.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isFile this #f)
        (JR.set-field! f_logoAbPath this (AbPath.jnew_2 (JR.send (DomSearchHelper.jm_getNode_2 (JR.get-field f_IMAGEPATH (LogoData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)) jm_getNodeValue_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.set-field! f_logoFile this (JR.send (DomSearchHelper.jm_getNode_2 (JR.get-field f_IMAGEFILENAME (LogoData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)) jm_getNodeValue_0))))) jp1)]
        [else
         ((lambda (_hashMap)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isFile this #t)
        (JR.send this jm_getFormData_1 _hashMap)))) jp1)]))

(define (LogoValidation.jnew_1 jp1)
  (JR.clinitChain Validation%)
  (define this (new LogoValidation% [jclass "LogoValidation"]))
  (LogoValidation.jinit_1 this jp1)
  this)



