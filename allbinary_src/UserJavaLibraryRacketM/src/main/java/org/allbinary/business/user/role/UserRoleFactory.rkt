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
;; package org.allbinary.business.user.role

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/business/user/modules/UserFactory.rkt" (UserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/AdminUserFactory.rkt" (AdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/StoreAdminUserFactory.rkt" (StoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/customer/CustomerStoreAdminUserFactory.rkt" (CustomerStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/order/OrderStoreAdminUserFactory.rkt" (OrderStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/order/adjust/AdjustOrderStoreAdminUserFactory.rkt" (AdjustOrderStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/order/review/ReviewOrderStoreAdminUserFactory.rkt" (ReviewOrderStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/order/ship/ShipOrderStoreAdminUserFactory.rkt" (ShipOrderStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/payment/PaymentStoreAdminUserFactory.rkt" (PaymentStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/product/ProductStoreAdminUserFactory.rkt" (ProductStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/web/WebStoreAdminUserFactory.rkt" (WebStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/web/view/editor/ViewEditorWebStoreAdminUserFactory.rkt" (ViewEditorWebStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/web/wizard/WizardWebStoreAdminUserFactory.rkt" (WizardWebStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/admin/store/web/workflow/editor/WorkflowEditorWebStoreAdminUserFactory.rkt" (WorkflowEditorWebStoreAdminUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/customer/subscriber/SubscriberUserFactory.rkt" (SubscriberUserFactory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/modules/customer/wholesale/WholesaleUserFactory.rkt" (WholesaleUserFactory.jnew_0)])
(lazy-require ["./BasicUserRoleFactory.rkt" (BasicUserRoleFactory.jm_getInstance_0)])
(lazy-require ["./UserRoleB.rkt" (UserRoleB.jnew_2)])
(provide (all-defined-out))

(define UserRoleFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.role.UserRoleFactory")
    (field [f_basicUserRoleFactory JR.null])
    (field [f_INSTALLER JR.null])
    (field [f_ADMINISTRATOR JR.null])
    (field [f_CUSTOMER JR.null])
    (field [f_SUBSCRIBERCUSTOMER JR.null])
    (field [f_WHOLESALECUSTOMER JR.null])
    (field [f_STOREMANAGER JR.null])
    (field [f_PRODUCTMANAGER JR.null])
    (field [f_CUSTOMERMANAGER JR.null])
    (field [f_PAYMENTMANAGER JR.null])
    (field [f_ORDERMANAGER JR.null])
    (field [f_WEBMANAGER JR.null])
    (field [f_REVIEWER JR.null])
    (field [f_SHIPPING JR.null])
    (field [f_ADJUSTER JR.null])
    (field [f_WORKFLOWEDITOR JR.null])
    (field [f_WIZARD JR.null])
    (field [f_VIEWEDITOR JR.null])))
(define (UserRoleFactory.jclassValue) UserRoleFactory%)
(JR.registerType "UserRoleFactory" UserRoleFactory%)

(define UserRoleFactory.jcell_instance 'jnone)
(define (UserRoleFactory.jstatic_instance)
  (when (eq? UserRoleFactory.jcell_instance 'jnone) (set! UserRoleFactory.jcell_instance (UserRoleFactory.jnew_0)))
  UserRoleFactory.jcell_instance)
(define (UserRoleFactory.jsetstatic_instance value) (set! UserRoleFactory.jcell_instance value))

(define (UserRoleFactory.jinit_0 this)
    (set-field! f_basicUserRoleFactory this (BasicUserRoleFactory.jm_getInstance_0))
    (set-field! f_INSTALLER this (UserRoleB.jnew_2 (JR.get-field f_INSTALLER (JR.get-field f_basicUserRoleFactory this)) JR.null))
    (set-field! f_ADMINISTRATOR this (UserRoleB.jnew_2 (JR.get-field f_ADMINISTRATOR (JR.get-field f_basicUserRoleFactory this)) (AdminUserFactory.jnew_0)))
    (set-field! f_CUSTOMER this (UserRoleB.jnew_2 (JR.get-field f_CUSTOMER (JR.get-field f_basicUserRoleFactory this)) (UserFactory.jnew_0)))
    (set-field! f_SUBSCRIBERCUSTOMER this (UserRoleB.jnew_2 (JR.get-field f_SUBSCRIBERCUSTOMER (JR.get-field f_basicUserRoleFactory this)) (SubscriberUserFactory.jnew_0)))
    (set-field! f_WHOLESALECUSTOMER this (UserRoleB.jnew_2 (JR.get-field f_WHOLESALECUSTOMER (JR.get-field f_basicUserRoleFactory this)) (WholesaleUserFactory.jnew_0)))
    (set-field! f_STOREMANAGER this (UserRoleB.jnew_2 (JR.get-field f_STOREMANAGER (JR.get-field f_basicUserRoleFactory this)) (StoreAdminUserFactory.jnew_0)))
    (set-field! f_PRODUCTMANAGER this (UserRoleB.jnew_2 (JR.get-field f_PRODUCTMANAGER (JR.get-field f_basicUserRoleFactory this)) (ProductStoreAdminUserFactory.jnew_0)))
    (set-field! f_CUSTOMERMANAGER this (UserRoleB.jnew_2 (JR.get-field f_CUSTOMERMANAGER (JR.get-field f_basicUserRoleFactory this)) (CustomerStoreAdminUserFactory.jnew_0)))
    (set-field! f_PAYMENTMANAGER this (UserRoleB.jnew_2 (JR.get-field f_PAYMENTMANAGER (JR.get-field f_basicUserRoleFactory this)) (PaymentStoreAdminUserFactory.jnew_0)))
    (set-field! f_ORDERMANAGER this (UserRoleB.jnew_2 (JR.get-field f_ORDERMANAGER (JR.get-field f_basicUserRoleFactory this)) (OrderStoreAdminUserFactory.jnew_0)))
    (set-field! f_WEBMANAGER this (UserRoleB.jnew_2 (JR.get-field f_WEBMANAGER (JR.get-field f_basicUserRoleFactory this)) (WebStoreAdminUserFactory.jnew_0)))
    (set-field! f_REVIEWER this (UserRoleB.jnew_2 (JR.get-field f_REVIEWER (JR.get-field f_basicUserRoleFactory this)) (ReviewOrderStoreAdminUserFactory.jnew_0)))
    (set-field! f_SHIPPING this (UserRoleB.jnew_2 (JR.get-field f_SHIPPING (JR.get-field f_basicUserRoleFactory this)) (ShipOrderStoreAdminUserFactory.jnew_0)))
    (set-field! f_ADJUSTER this (UserRoleB.jnew_2 (JR.get-field f_ADJUSTER (JR.get-field f_basicUserRoleFactory this)) (AdjustOrderStoreAdminUserFactory.jnew_0)))
    (set-field! f_WORKFLOWEDITOR this (UserRoleB.jnew_2 (JR.get-field f_WORKFLOWEDITOR (JR.get-field f_basicUserRoleFactory this)) (WorkflowEditorWebStoreAdminUserFactory.jnew_0)))
    (set-field! f_WIZARD this (UserRoleB.jnew_2 (JR.get-field f_WIZARD (JR.get-field f_basicUserRoleFactory this)) (WizardWebStoreAdminUserFactory.jnew_0)))
    (set-field! f_VIEWEDITOR this (UserRoleB.jnew_2 (JR.get-field f_VIEWEDITOR (JR.get-field f_basicUserRoleFactory this)) (ViewEditorWebStoreAdminUserFactory.jnew_0)))
  (void))
(define (UserRoleFactory.jnew_0)
  (define this (new UserRoleFactory% [jclass "UserRoleFactory"]))
  (UserRoleFactory.jinit_0 this)
  this)

(define (UserRoleFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (UserRoleFactory.jstatic_instance)))))



