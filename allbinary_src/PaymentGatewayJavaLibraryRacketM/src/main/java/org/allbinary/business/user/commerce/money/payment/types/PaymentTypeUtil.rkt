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
;; package org.allbinary.business.user.commerce.money.payment.types

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewaysData.rkt" (PaymentGatewaysData.jstatic_NAME)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define PaymentTypeUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_PAYMENTGATEWAYFILEPATHSTRING JR.null])
    (field [f_SHIPPINGMETHODSFILENAME JR.null])
    (field [f_defaultName JR.null])
    (field [f_paymentTypeVector JR.null])
    (define/public (jm_add_1 _paymentType)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_paymentTypeVector this) jm_add_1 _paymentType))))
    (define/public (jm_get_1 _paymentTypeString)
    (let ([_size JR.null][_paymentType JR.null][_i JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_paymentTypeVector this) jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _paymentType (JR.send (JR.get-field f_paymentTypeVector this) jm_get_1 _i))
            (when (eq? (JR.send (JR.send (JR.send _paymentType jm_getBasicPaymentType_0) jm_getName_0) jm_compareTo_1 _paymentTypeString) 0)
                (begin
                (jreturn _paymentType))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (raise (JR.newException "Exception" (JR.concat "Unknown PaymentType: " _paymentTypeString))))))
    (define/public (jm_initDefault_1 _storeName)
    (let ([_stringBuffer JR.null][_abPath JR.null][_data JR.null][_document JR.null][_nodeList JR.null][_node JR.null][_defaultPaymentGatewayNode JR.null][_defaultPaymentGatewayNodeValue JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENT (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "initDefault Payment: " (JR.get-field f_defaultName this)) this "initDefault")))
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_defaultName this))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
            (JR.send _stringBuffer jm_append_1 _storeName)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_PAYMENTGATEWAYFILEPATHSTRING this))
            (set! _abPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_SHIPPINGMETHODSFILENAME this)))
            (set! _data (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0))) jm_get_1 _abPath))
            (set! _document (DomDocumentHelper.jm_create_1 _data))
            (set! _nodeList (JR.send _document jm_getElementsByTagName_1 (PaymentGatewaysData.jstatic_NAME)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _node (JR.send _nodeList jm_item_1 _index))
                (set! _defaultPaymentGatewayNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
                (set! _defaultPaymentGatewayNodeValue (DomNodeHelper.jm_getTextNodeValue_1 _defaultPaymentGatewayNode))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENT (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "DefaultPaymentGatewayNodeValue: " _defaultPaymentGatewayNodeValue) this "initDefault")))
                (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _defaultPaymentGatewayNodeValue))
                    (begin
                    (JR.set-field! f_defaultName this _defaultPaymentGatewayNodeValue))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
    (define/public (jm_getDefault_1 _storeName)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENT (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getDefault")))
        (JR.send this jm_initDefault_1 _storeName)
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_defaultName this)))
            (begin
            (jreturn (JR.send this jm_get_1 (JR.get-field f_defaultName this)))))
        (raise (JR.newException "Exception" (JR.concat "No Default: " (JR.get-field f_defaultName this)))))))
    (define/public (jm_isContain_1 _paymentType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_paymentTypeVector this) jm_contains_1 _paymentType)))))
    (define/public (jm_difference_1 _a_PaymentTypeVector)
    (let ([_diff JR.null][_size JR.null][_paymentType JR.null][_i JR.null])
      (let/ec jreturn
        (set! _diff (BasicArrayListD.jnew_0))
        (set! _size (JR.send (JR.get-field f_paymentTypeVector this) jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _paymentType (JR.send (JR.get-field f_paymentTypeVector this) jm_get_1 _i))
            (when (not (JR.send _a_PaymentTypeVector jm_contains_1 _paymentType))
                (begin
                (JR.send _diff jm_add_1 _paymentType))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _diff))))))
(define (PaymentTypeUtil.jclassValue) PaymentTypeUtil%)
(JR.registerType "PaymentTypeUtil" PaymentTypeUtil%)

(define PaymentTypeUtil.jclinit_done #f)
(define (PaymentTypeUtil.jclinit)
  (unless PaymentTypeUtil.jclinit_done
    (set! PaymentTypeUtil.jclinit_done #t)
    (PaymentTypeUtil.jinitializer)))

(JR.registerClass! PaymentTypeUtil% #f PaymentTypeUtil.jclinit)

(define PaymentTypeUtil.jcell_instance 'jnone)
(define (PaymentTypeUtil.jstatic_instance)
  (PaymentTypeUtil.jclinit)
  (when (eq? PaymentTypeUtil.jcell_instance 'jnone) (set! PaymentTypeUtil.jcell_instance (PaymentTypeUtil.jnew_0)))
  PaymentTypeUtil.jcell_instance)
(define (PaymentTypeUtil.jsetstatic_instance value)
  (PaymentTypeUtil.jclinit) (set! PaymentTypeUtil.jcell_instance value))

(define (PaymentTypeUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (set-field! f_SHIPPINGMETHODSFILENAME this "paymentGatewayTypes.xml")
    (set-field! f_defaultName this JR.null)
    (set-field! f_paymentTypeVector this (BasicArrayListD.jnew_0))
    (let ([_stringBuffer JR.null][_sep JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _sep (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 "generic")
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 "user")
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 "commerce")
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 "money")
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 "payment")
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 "gateway")
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.set-field! f_PAYMENTGATEWAYFILEPATHSTRING this (JR.send _stringBuffer jm_toString_0)))))
(define (PaymentTypeUtil.jnew_0)
  (PaymentTypeUtil.jclinit)
  (define this (new PaymentTypeUtil% [jclass "PaymentTypeUtil"]))
  (PaymentTypeUtil.jinit_0 this)
  this)

(define (PaymentTypeUtil.jm_getInstance_0)
  (PaymentTypeUtil.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (PaymentTypeUtil.jstatic_instance)))))

(define (PaymentTypeUtil.jinitializer)
    (let ()
      (let/ec jreturn (void))))



