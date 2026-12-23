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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicViewData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.BasicViewData")
    (field [f_GENERICDIR JR.null])
    (field [f_USERDIR JR.null])
    (field [f_ADDRESSDIR JR.null])
    (field [f_BILLINGADDRESSDIR JR.null])
    (field [f_SHIPPINGADDRESSDIR JR.null])
    (field [f_COMMERCEDIR JR.null])
    (field [f_INVENTORYDIR JR.null])
    (field [f_BASKETDIR JR.null])
    (field [f_ITEMDIR JR.null])
    (field [f_MONEYDIR JR.null])
    (field [f_SHIPPINGDIR JR.null])
    (field [f_ORDERDIR JR.null])
    (field [f_ORDEREMAILDIR JR.null])
    (field [f_ORDERHISTORYDIR JR.null])
    (field [f_ORDERREVIEWDIR JR.null])
    (field [f_PAYMENTDIR JR.null])
    (field [f_GENERATIONDIR JR.null])
    (field [f_PRODUCTSDIR JR.null])
    (field [f_IGNOREXMLXSL JR.null])
    (field [f_REVIEWORDERVIEWXSL JR.null])
    (field [f_ORDERVIEWXSL JR.null])
    (field [f_INVENTORYXSL JR.null])
    (field [f_BASKETXSL JR.null])
    (field [f_CHECKOUTBASKETXSL JR.null])
    (field [f_MINIBASKETXSL JR.null])
    (field [f_BILLINGADDRESSCHANGEFORMXSL JR.null])
    (field [f_BILLINGADDRESSINPUTFORMXSL JR.null])
    (field [f_BILLINGADDRESSVIEWXSL JR.null])
    (field [f_SHIPPINGADDRESSCHANGEFORMXSL JR.null])
    (field [f_SHIPPINGADDRESSINPUTFORMXSL JR.null])
    (field [f_SHIPPINGADDRESSVIEWXSL JR.null])
    (field [f_NEWTAXADDRESSXSL JR.null])
    (field [f_EDITTAXADDRESSXSL JR.null])
    (field [f_SHIPPINGMETHODSXSL JR.null])
    (field [f_ORDERCUSTOMEREMAILVIEWXSL JR.null])
    (field [f_ORDERMANAGEREMAILVIEWXSL JR.null])
    (field [f_EDITCUSTOMERXSL JR.null])
    (field [f_ORDERHISTORYXSL JR.null])
    (field [f_PAYMENTVIEWXSL JR.null])
    (field [f_SUMMARYXSL JR.null])
    (field [f_PAYMENTGATEWAYOPTIONSXSL JR.null])
    (field [f_MAKEPAYMENTVIEWXSL JR.null])))
(define (BasicViewData.jclassValue) BasicViewData%)
(JR.registerType "BasicViewData" BasicViewData%)

(define BasicViewData.jcell_instance 'jnone)
(define (BasicViewData.jstatic_instance)
  (when (eq? BasicViewData.jcell_instance 'jnone) (set! BasicViewData.jcell_instance (BasicViewData.jnew_0)))
  BasicViewData.jcell_instance)
(define (BasicViewData.jsetstatic_instance value) (set! BasicViewData.jcell_instance value))

(define (BasicViewData.jinit_0 this)
    (set-field! f_GENERICDIR this "generic/")
    (set-field! f_USERDIR this (JR.concat (JR.get-field f_GENERICDIR this) "user/"))
    (set-field! f_ADDRESSDIR this (JR.concat (JR.get-field f_USERDIR this) "address/"))
    (set-field! f_BILLINGADDRESSDIR this (JR.concat (JR.get-field f_ADDRESSDIR this) "billing/"))
    (set-field! f_SHIPPINGADDRESSDIR this (JR.concat (JR.get-field f_ADDRESSDIR this) "shipping/"))
    (set-field! f_COMMERCEDIR this (JR.concat (JR.get-field f_USERDIR this) "commerce/"))
    (set-field! f_INVENTORYDIR this (JR.concat (JR.get-field f_COMMERCEDIR this) "inventory/"))
    (set-field! f_BASKETDIR this (JR.concat (JR.get-field f_INVENTORYDIR this) "basket/"))
    (set-field! f_ITEMDIR this (JR.concat (JR.get-field f_INVENTORYDIR this) "item/"))
    (set-field! f_MONEYDIR this (JR.concat (JR.get-field f_COMMERCEDIR this) "money/"))
    (set-field! f_SHIPPINGDIR this (JR.concat (JR.get-field f_COMMERCEDIR this) "shipping/"))
    (set-field! f_ORDERDIR this (JR.concat (JR.get-field f_INVENTORYDIR this) "order/"))
    (set-field! f_ORDEREMAILDIR this (JR.concat (JR.get-field f_ORDERDIR this) "email/"))
    (set-field! f_ORDERHISTORYDIR this (JR.concat (JR.get-field f_ORDERDIR this) "history/"))
    (set-field! f_ORDERREVIEWDIR this (JR.concat (JR.get-field f_ORDERDIR this) "review/"))
    (set-field! f_PAYMENTDIR this (JR.concat (JR.get-field f_MONEYDIR this) "payment/"))
    (set-field! f_GENERATIONDIR this (JR.concat (JR.get-field f_GENERICDIR this) "generation/"))
    (set-field! f_PRODUCTSDIR this (JR.concat (JR.get-field f_GENERICDIR this) "products/"))
    (set-field! f_IGNOREXMLXSL this (JR.concat (JR.get-field f_GENERICDIR this) "ignoreXmlView.xsl"))
    (set-field! f_REVIEWORDERVIEWXSL this (JR.concat (JR.get-field f_ORDERREVIEWDIR this) "reviewOrderView.xsl"))
    (set-field! f_ORDERVIEWXSL this (JR.get-field f_REVIEWORDERVIEWXSL this))
    (set-field! f_INVENTORYXSL this (JR.concat (JR.get-field f_INVENTORYDIR this) "inventory.xsl"))
    (set-field! f_BASKETXSL this (JR.concat (JR.get-field f_BASKETDIR this) "basket.xsl"))
    (set-field! f_CHECKOUTBASKETXSL this (JR.concat (JR.get-field f_BASKETDIR this) "staticBasket.xsl"))
    (set-field! f_MINIBASKETXSL this (JR.concat (JR.get-field f_BASKETDIR this) "miniBasket.xsl"))
    (set-field! f_BILLINGADDRESSCHANGEFORMXSL this (JR.concat (JR.get-field f_BILLINGADDRESSDIR this) "billingAddressChangeForm.xsl"))
    (set-field! f_BILLINGADDRESSINPUTFORMXSL this (JR.concat (JR.get-field f_BILLINGADDRESSDIR this) "billingAddressInputForm.xsl"))
    (set-field! f_BILLINGADDRESSVIEWXSL this (JR.concat (JR.get-field f_BILLINGADDRESSDIR this) "billingAddressView.xsl"))
    (set-field! f_SHIPPINGADDRESSCHANGEFORMXSL this (JR.concat (JR.get-field f_SHIPPINGADDRESSDIR this) "shippingAddressChangeForm.xsl"))
    (set-field! f_SHIPPINGADDRESSINPUTFORMXSL this (JR.concat (JR.get-field f_SHIPPINGADDRESSDIR this) "shippingAddressInputForm.xsl"))
    (set-field! f_SHIPPINGADDRESSVIEWXSL this (JR.concat (JR.get-field f_SHIPPINGADDRESSDIR this) "shippingAddressView.xsl"))
    (set-field! f_NEWTAXADDRESSXSL this (JR.concat (JR.get-field f_SHIPPINGADDRESSDIR this) "newTaxAddressView.xsl"))
    (set-field! f_EDITTAXADDRESSXSL this (JR.concat (JR.get-field f_SHIPPINGADDRESSDIR this) "editTaxAddressView.xsl"))
    (set-field! f_SHIPPINGMETHODSXSL this (JR.concat (JR.get-field f_SHIPPINGDIR this) "shippingMethods.xsl"))
    (set-field! f_ORDERCUSTOMEREMAILVIEWXSL this (JR.concat (JR.get-field f_ORDEREMAILDIR this) "orderCustomerEmailView.xsl"))
    (set-field! f_ORDERMANAGEREMAILVIEWXSL this (JR.concat (JR.get-field f_ORDEREMAILDIR this) "orderManagerEmailView.xsl"))
    (set-field! f_EDITCUSTOMERXSL this (JR.concat (JR.get-field f_USERDIR this) "editCustomerInputForm.xsl"))
    (set-field! f_ORDERHISTORYXSL this (JR.concat (JR.get-field f_ORDERHISTORYDIR this) "orderHistory.xsl"))
    (set-field! f_PAYMENTVIEWXSL this (JR.concat (JR.get-field f_PAYMENTDIR this) "paymentView.xsl"))
    (set-field! f_SUMMARYXSL this (JR.concat (JR.get-field f_ITEMDIR this) "summary/summary.xsl"))
    (set-field! f_PAYMENTGATEWAYOPTIONSXSL this (JR.concat (JR.get-field f_PAYMENTDIR this) "paymentGatewayOptions.xsl"))
    (set-field! f_MAKEPAYMENTVIEWXSL this (JR.concat (JR.concat (JR.get-field f_PAYMENTDIR this) "invoice/") "makePayment.xsl"))
    (let ()
      (let/ec jreturn (void))))
(define (BasicViewData.jnew_0)
  (define this (new BasicViewData% [jclass "BasicViewData"]))
  (BasicViewData.jinit_0 this)
  this)

(define (BasicViewData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicViewData.jstatic_instance)))))



