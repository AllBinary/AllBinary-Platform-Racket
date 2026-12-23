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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "./TableTag.rkt")
(lazy-require ["../../admin/taghelpers/DownloadItemsHelperFactory.rkt" (DownloadItemsHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/DownloadItemsRequestHelperFactory.rkt" (DownloadItemsRequestHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_BACKUP GLOBALS2.jstatic_RESTORE)])
(lazy-require ["./ParentInventoryTagHelper.rkt" (ParentInventoryTagHelper.jm_getInstance_0)])
(lazy-require ["./AbTagData.rkt" (AbTagData.jstatic_PARENT)])
(provide (all-defined-out))
(provide (all-from-out "./TableTag.rkt"))

(define DownloadItemsTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.DownloadItemsTag")
    (define/override (jm_doStartTag_0)
    (let ([_parentTag JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (TableTag.jstatic_SKIP_BODY))))])
            (when (JR.send this jm_isEnabled_0)
                (begin
                (when (not (JR.null? (JR.send this jm_getCommand_0)))
                    (begin
                    (when (and (and (and (not (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_BACKUP)) 0)) (not (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_RESTORE)) 0))) (not (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_CREATE (JR.get-field f_commonStrings this))) 0))) (not (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DROP (JR.get-field f_commonStrings this))) 0)))
                        (begin
                        (set! _parentTag (JR.send this jm_getParent_0))
                        (JR.send (ParentInventoryTagHelper.jm_getInstance_0) jm_isValid_2 this _parentTag)
                        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (AbTagData.jstatic_PARENT) _parentTag)))
                    (jreturn (super jm_doStartTag_0))))))
            (jreturn (TableTag.jstatic_SKIP_BODY))))))))
(define (DownloadItemsTag.jclassValue) DownloadItemsTag%)
(JR.registerType "DownloadItemsTag" DownloadItemsTag%)

(JR.registerClass! DownloadItemsTag% TableTag% #f)

(define (DownloadItemsTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (DownloadItemsHelperFactory.jnew_0))
        (JR.send this jm_setTagRequestHelperFactory_1 (DownloadItemsRequestHelperFactory.jnew_0)))))
(define (DownloadItemsTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new DownloadItemsTag% [jclass "DownloadItemsTag"]))
  (DownloadItemsTag.jinit_0 this)
  this)



