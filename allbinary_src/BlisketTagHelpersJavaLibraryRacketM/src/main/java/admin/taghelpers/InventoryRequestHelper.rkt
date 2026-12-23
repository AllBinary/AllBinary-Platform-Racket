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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./ModifyTable.rkt")
(lazy-require ["../../admin/tags/AbTagData.rkt" (AbTagData.jstatic_PARENT)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./InventoryItemViewParentTagHelper.rkt" (InventoryItemViewParentTagHelper.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTable.rkt"))

(define InventoryRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.InventoryRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_basicItemData JR.null])
    (field [f_itemInterface JR.null])
    (define/override (jm_insert_0)
    (let ([_dataMappingInterface JR.null][_values JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add item to Inventory")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insert()" _e)))
            (jreturn _error)))])
            (set! _dataMappingInterface (JR.send this jm_getItemInterface_0))
            (set! _values (JR.send _dataMappingInterface jm_toVector_0))
            (JR.send (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0) jm_insert_1 _values)
            (set! _success "Successfully Added Product")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ([_dataMappingInterface JR.null][_id JR.null][_stringBuffer JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to remove item with from Inventory")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)) _e)))
            (jreturn _error)))])
            (set! _dataMappingInterface (JR.send this jm_getItemInterface_0))
            (set! _id (JR.send _dataMappingInterface jm_getKey_0))
            (JR.send (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0) jm_deleteWhere_2 (JR.get-field f_ID (JR.get-field f_basicItemData this)) _id)
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Successfully Removed the item with ")
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_ID (JR.get-field f_basicItemData this)))
            (JR.send _stringBuffer jm_append_1 "=")
            (JR.send _stringBuffer jm_append_1 _id)
            (JR.send _stringBuffer jm_append_1 " from to the Inventory table")
            (set! _success (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (jreturn _success)))))
    (define/override (jm_update_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed To Update Item")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (JR.send this jm_delete_0)
            (JR.send this jm_insert_0)
            (set! _success "Item Successfully Updated")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn _success)))))
    (define/public (jm_getItemInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_itemInterface this)))))))
(define (InventoryRequestHelper.jclassValue) InventoryRequestHelper%)
(JR.registerType "InventoryRequestHelper" InventoryRequestHelper%)

(JR.registerClass! InventoryRequestHelper% ModifyTable% #f)

(define (InventoryRequestHelper.jinit_2 this _propertiesHashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    (let ([_inventoryTag JR.null][_itemView JR.null])
      (let/ec jreturn
        (set! _inventoryTag (JR.send _propertiesHashMap jm_get_1 (AbTagData.jstatic_PARENT)))
        (set! _itemView (JR.send (InventoryItemViewParentTagHelper.jm_getInstance_0) jm_getInventoryItemView_1 _inventoryTag))
        (JR.set-field! f_itemInterface this (JR.send _itemView jm_getItemInterface_0)))))
(define (InventoryRequestHelper.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new InventoryRequestHelper% [jclass "InventoryRequestHelper"]))
  (InventoryRequestHelper.jinit_2 this _propertiesHashMap _pageContext)
  this)



