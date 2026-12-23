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
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntityFactory.rkt" (DownloadItemsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./InventoryItemViewParentTagHelper.rkt" (InventoryItemViewParentTagHelper.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTable.rkt"))

(define DownloadItemsRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.DownloadItemsRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_downloadableItem JR.null])
    (define/override (jm_insert_0)
    (let ([_vector JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error (JR.concat (JR.concat "Failed to insert " (JR.send (JR.get-field f_downloadableItem this) jm_getId_0)) " into downloaditems table"))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "inserts()" _e)))
            (jreturn _error)))])
            (set! _vector (JR.send (JR.get-field f_downloadableItem this) jm_toVector_0))
            (JR.send (JR.send (DownloadItemsEntityFactory.jm_getInstance_0) jm_getDownloadItemsEntityInstance_0) jm_insert_1 _vector)
            (set! _success (JR.concat (JR.concat "Successfully inserted " (JR.send (JR.get-field f_downloadableItem this) jm_getId_0)) " into downloaditems table"))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to delete")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
            (jreturn _error)))])
            (JR.send (JR.send (DownloadItemsEntityFactory.jm_getInstance_0) jm_getDownloadItemsEntityInstance_0) jm_delete_1 (JR.send (JR.get-field f_downloadableItem this) jm_getId_0))
            (set! _success "Successfully deleted")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "delete()")))
            (jreturn _success)))))
    (define/override (jm_update_0)
    (let ([_success JR.null][_values JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error (JR.concat "Failed to update: " (JR.send (JR.get-field f_downloadableItem this) jm_getId_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _success "Update Successful")
            (set! _values (JR.send (JR.get-field f_downloadableItem this) jm_toHashMap_0))
            (JR.send (JR.send (DownloadItemsEntityFactory.jm_getInstance_0) jm_getDownloadItemsEntityInstance_0) jm_update_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.send (JR.get-field f_downloadableItem this) jm_getId_0) (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) _success) this "update()")))
            (jreturn _success)))))))
(define (DownloadItemsRequestHelper.jclassValue) DownloadItemsRequestHelper%)
(JR.registerType "DownloadItemsRequestHelper" DownloadItemsRequestHelper%)

(JR.registerClass! DownloadItemsRequestHelper% ModifyTable% #f)

(define (DownloadItemsRequestHelper.jinit_2 this _hashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_inventoryTag JR.null][_inventoryItemViewParentTagHelper JR.null][_downloadableInventoryItemView JR.null])
      (let/ec jreturn
        (set! _inventoryTag (JR.send _hashMap jm_get_1 (AbTagData.jstatic_PARENT)))
        (set! _inventoryItemViewParentTagHelper (InventoryItemViewParentTagHelper.jm_getInstance_0))
        (set! _downloadableInventoryItemView (JR.send _inventoryItemViewParentTagHelper jm_getDownloadableInventoryItemView_1 _inventoryTag))
        (JR.set-field! f_downloadableItem this (JR.send _downloadableInventoryItemView jm_getDownloadableItem_0)))))
(define (DownloadItemsRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new DownloadItemsRequestHelper% [jclass "DownloadItemsRequestHelper"]))
  (DownloadItemsRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



