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
;; package org.allbinary.business.user.commerce.money.tax

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/DynamicObjectData.rkt" (DynamicObjectData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/tax/components/TaxData.rkt" (TaxData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/tax/modules/SimpleStateTaxModule.rkt" (SimpleStateTaxModule.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define TaxFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.tax.TaxFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_TAXATIONFILENAME JR.null])
    (define/public (jm_getInstance_2 _abeClientInformation _storeFrontInterface)
    (let ([_stringBuffer JR.null][_abPath JR.null][_transformInfoObjectConfigData JR.null][_data JR.null][_document JR.null][_taxNameNodeList JR.null][_node JR.null][_nodeList JR.null][_classNameNode JR.null][_className JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send _storeFrontInterface jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "generic")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "taxes")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (set! _abPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_TAXATIONFILENAME this)))
        (set! _transformInfoObjectConfigData (TransformInfoObjectConfigData.jm_getInstance_0))
        (set! _data (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION _transformInfoObjectConfigData) (JR.get-field f_ENCRYPTED_EXTENSION _transformInfoObjectConfigData)) jm_get_1 _abPath))
        (set! _document (DomDocumentHelper.jm_create_1 _data))
        (set! _taxNameNodeList (JR.send _document jm_getElementsByTagName_1 (TaxData.jstatic_NAME)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _taxNameNodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _node (JR.send _taxNameNodeList jm_item_1 _index))
            (set! _nodeList (JR.send _node jm_getChildNodes_0))
            (if (not (JR.null? _nodeList))
                (begin
                (set! _classNameNode (DomSearchHelper.jm_getNode_2 (DynamicObjectData.jstatic_NAME) _nodeList))
                (if (not (JR.null? _classNameNode))
                    (begin
                    (set! _className (DomNodeHelper.jm_getTextNodeValue_1 _classNameNode))
                    (jreturn (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_2 _abeClientInformation _className)))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAX (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Class Node Null" this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this))))))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAX (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Tax Name Node Node Children" this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (SimpleStateTaxModule.jnew_0)))))))
(define (TaxFactory.jclassValue) TaxFactory%)
(JR.registerType "TaxFactory" TaxFactory%)

(define TaxFactory.jcell_instance 'jnone)
(define (TaxFactory.jstatic_instance)
  (when (eq? TaxFactory.jcell_instance 'jnone) (set! TaxFactory.jcell_instance (TaxFactory.jnew_0)))
  TaxFactory.jcell_instance)
(define (TaxFactory.jsetstatic_instance value) (set! TaxFactory.jcell_instance value))

(define (TaxFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_TAXATIONFILENAME this "taxationMethod.xml")
    (let ()
      (let/ec jreturn (void))))
(define (TaxFactory.jnew_0)
  (define this (new TaxFactory% [jclass "TaxFactory"]))
  (TaxFactory.jinit_0 this)
  this)

(define (TaxFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TaxFactory.jstatic_instance)))))



