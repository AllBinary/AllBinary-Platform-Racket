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
;; package org.allbinary.business.user.commerce.money.tax.modules

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/lang/Float.rkt"
  "../../../../../../../../java/lang/Boolean.rkt"
  "./TaxModuleInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/address/StreetAddressData.rkt" (StreetAddressData.jstatic_NAME)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/tax/components/TaxData.rkt" (TaxData.jstatic_RATE TaxData.jstatic_NAME)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TaxModuleInterface.rkt"))

(define SimpleStateTaxModule%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_streetAddress JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_ALL JR.null])
    (field [f_STATETAXPATH JR.null])
    (field [f_STATETAXFILE JR.null])
    (field [f_document JR.null])
    (define/public (jm_getTaxRate_2 _streetAddress _storeFrontInterface)
    (let ([_fileAbPath JR.null][_data JR.null][_state JR.null][_country JR.null][_nodeList JR.null][_node JR.null][_taxNodeChildren JR.null][_streetAddressNode JR.null][_taxableStreetAddress JR.null][_stringValidationUtil JR.null][_rateNode JR.null][_taxRate JR.null][_taxRateFloat JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_streetAddress this _streetAddress)
        (JR.set-field! f_storeFrontInterface this _storeFrontInterface)
        (set! _fileAbPath (AbPath.jnew_2 (JR.concat (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) (JR.send (JR.get-field f_storeFrontInterface this) jm_getName_0)) (JR.get-field f_STATETAXPATH this)) (JR.get-field f_STATETAXFILE this)))
        (set! _data (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0))) jm_get_1 _fileAbPath))
        (JR.set-field! f_document this (DomDocumentHelper.jm_create_1 _data))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAX (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Tax Doc: " (XmlDocumentHelper.jm_toString_1 (JR.get-field f_document this))) this "getTaxRate")))
        (set! _state (JR.send (JR.get-field f_streetAddress this) jm_getState_0))
        (set! _country (JR.send (JR.get-field f_streetAddress this) jm_getCountry_0))
        (set! _state (JR.toUpperCase _state))
        (set! _nodeList (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (TaxData.jstatic_NAME)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _node (JR.send _nodeList jm_item_1 _index))
            (set! _taxNodeChildren (JR.send _node jm_getChildNodes_0))
            (set! _streetAddressNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_NAME) _taxNodeChildren))
            (set! _taxableStreetAddress (StreetAddress.jnew_1 _streetAddressNode))
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (when (and (and (not (JR.send _stringValidationUtil jm_isEmpty_1 _country)) (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send _taxableStreetAddress jm_getCountry_0)))) (eq? (JR.compareTo _country (JR.send _taxableStreetAddress jm_getCountry_0)) 0))
                (begin
                (when (and (and (not (JR.null? _state)) (not (JR.null? (JR.send _taxableStreetAddress jm_getState_0)))) (eq? (JR.compareTo _state (JR.send _taxableStreetAddress jm_getState_0)) 0))
                    (begin
                    (set! _rateNode (DomSearchHelper.jm_getNode_2 (TaxData.jstatic_RATE) _taxNodeChildren))
                    (set! _taxRate (DomNodeHelper.jm_getTextNodeValue_1 _rateNode))
                    (set! _taxRateFloat (* (JR.toDouble _taxRate) .01))
                    (jreturn _taxRateFloat))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn 0))))
    (define/public (jm_isValid_2 _streetAddress _storeFrontInterface)
    (let ([_fileAbPath JR.null][_data JR.null][_country JR.null][_rootNode JR.null][_nodeList JR.null][_node JR.null][_taxNodeChildren JR.null][_streetAddressNode JR.null][_stringBuffer JR.null][_taxableStreetAddress JR.null][_stringValidationUtil JR.null][_state JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (JR.set-field! f_streetAddress this _streetAddress)
            (JR.set-field! f_storeFrontInterface this _storeFrontInterface)
            (set! _fileAbPath (AbPath.jnew_2 (JR.concat (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) (JR.send (JR.get-field f_storeFrontInterface this) jm_getName_0)) (JR.get-field f_STATETAXPATH this)) (JR.get-field f_STATETAXFILE this)))
            (set! _data (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0))) jm_get_1 _fileAbPath))
            (JR.set-field! f_document this (DomDocumentHelper.jm_create_1 _data))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAX (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Tax Doc: " (XmlDocumentHelper.jm_toString_1 (JR.get-field f_document this))) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (set! _country (JR.send (JR.get-field f_streetAddress this) jm_getCountry_0))
            (set! _rootNode (JR.send (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (JR.get-field f_NAME (TransformInfoObjectConfigData.jm_getInstance_0))) jm_item_1 0))
            (set! _nodeList (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (TaxData.jstatic_NAME)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _node (JR.send _nodeList jm_item_1 _index))
                (set! _taxNodeChildren (JR.send _node jm_getChildNodes_0))
                (set! _streetAddressNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_NAME) _taxNodeChildren))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAX (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "StreetAddress Node: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _streetAddressNode jm_getNodeName_0))
                    (JR.send _stringBuffer jm_append_1 " Value: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _streetAddressNode jm_getNodeValue_0))
                    (JR.send _stringBuffer jm_append_1 " Number Of Children: ")
                    (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.send _streetAddressNode jm_getChildNodes_0) jm_getLength_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (set! _taxableStreetAddress (StreetAddress.jnew_1 _streetAddressNode))
                (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
                (when (and (and (not (JR.send _stringValidationUtil jm_isEmpty_1 _country)) (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send _taxableStreetAddress jm_getCountry_0)))) (eq? (JR.send (JR.send _taxableStreetAddress jm_getCountry_0) jm_compareTo_1 (JR.get-field f_ALL this)) 0))
                    (begin
                    (jreturn #t)))
                (when (and (and (not (JR.send _stringValidationUtil jm_isEmpty_1 _country)) (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send _taxableStreetAddress jm_getCountry_0)))) (eq? (JR.compareTo _country (JR.send _taxableStreetAddress jm_getCountry_0)) 0))
                    (begin
                    (set! _state (JR.send (JR.get-field f_streetAddress this) jm_getState_0))
                    (when (not (JR.null? _state))
                        (begin
                        (jreturn #t))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f)))))))
(define (SimpleStateTaxModule.jclassValue) SimpleStateTaxModule%)
(JR.registerType "SimpleStateTaxModule" SimpleStateTaxModule%)

(define (SimpleStateTaxModule.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (set-field! f_ALL this (JR.get-field f_STAR (CommonPhoneStrings.jm_getInstance_0)))
    (set-field! f_STATETAXPATH this "/generic/taxes/")
    (set-field! f_STATETAXFILE this "stateTaxation.xml")
    
    (let ()
      (let/ec jreturn (void))))
(define (SimpleStateTaxModule.jnew_0)
  (define this (new SimpleStateTaxModule% [jclass "SimpleStateTaxModule"]))
  (SimpleStateTaxModule.jinit_0 this)
  this)



