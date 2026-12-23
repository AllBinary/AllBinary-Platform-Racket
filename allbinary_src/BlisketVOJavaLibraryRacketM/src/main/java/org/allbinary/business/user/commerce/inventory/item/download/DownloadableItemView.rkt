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
;; package org.allbinary.business.user.commerce.inventory.item.download

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/Calendar.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../java/util/Set.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./DownloadItemData.rkt" (DownloadItemData.jstatic_VALID_TIME_YEARS DownloadItemData.jstatic_VALID_TIME_MONTHS DownloadItemData.jstatic_VALID_TIME_DAYS DownloadItemData.jstatic_VALID_TIME_HOURS DownloadItemData.jstatic_VALID_TIME_MINUTES DownloadItemData.jstatic_VALID_TIME_SECONDS DownloadItemData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define DownloadableItemView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_downloadableItem JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_totalTime JR.null][_calendar JR.null][_year JR.null][_month JR.null][_day JR.null][_hour JR.null][_minute JR.null][_second JR.null][_yearDelta JR.null][_monthDelta JR.null][_dayDelta JR.null][_hourDelta JR.null][_minuteDelta JR.null][_secondDelta JR.null][_keySet JR.null][_node JR.null][_stringUtil JR.null][_nameArray JR.null][_size JR.null][_name JR.null][_value JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "toXmlNode")))
        (set! _hashMap (JR.send (JR.get-field f_downloadableItem this) jm_toHashMap_0))
        (set! _totalTime (JR.valueCall (JR.send (JR.get-field f_downloadableItem this) jm_getValidTime_0) 'jm_longValue_0))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _year (JR.send _calendar jm_get_1 (Calendar.jstatic_YEAR)))
        (set! _month (JR.send _calendar jm_get_1 (Calendar.jstatic_MONTH)))
        (set! _day (JR.send _calendar jm_get_1 (Calendar.jstatic_DAY_OF_MONTH)))
        (set! _hour (JR.send _calendar jm_get_1 (Calendar.jstatic_HOUR)))
        (set! _minute (JR.send _calendar jm_get_1 (Calendar.jstatic_MINUTE)))
        (set! _second (JR.send _calendar jm_get_1 (Calendar.jstatic_SECOND)))
        (JR.send _calendar jm_setTimeInMillis_1 (JR.i64 (+ (JR.send _calendar jm_getTimeInMillis_0) _totalTime)))
        (set! _yearDelta (JR.send _calendar jm_get_1 (Calendar.jstatic_YEAR)))
        (set! _monthDelta (JR.send _calendar jm_get_1 (Calendar.jstatic_MONTH)))
        (set! _dayDelta (JR.send _calendar jm_get_1 (Calendar.jstatic_DAY_OF_MONTH)))
        (set! _hourDelta (JR.send _calendar jm_get_1 (Calendar.jstatic_HOUR)))
        (set! _minuteDelta (JR.send _calendar jm_get_1 (Calendar.jstatic_MINUTE)))
        (set! _secondDelta (JR.send _calendar jm_get_1 (Calendar.jstatic_SECOND)))
        (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_VALID_TIME_YEARS) (Integer.jm_valueOf_1 (JR.i32 (- _yearDelta _year))))
        (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_VALID_TIME_MONTHS) (Integer.jm_valueOf_1 (JR.i32 (- _monthDelta _month))))
        (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_VALID_TIME_DAYS) (Integer.jm_valueOf_1 (JR.i32 (- _dayDelta _day))))
        (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_VALID_TIME_HOURS) (Integer.jm_valueOf_1 (JR.i32 (- _hourDelta _hour))))
        (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_VALID_TIME_MINUTES) (Integer.jm_valueOf_1 (JR.i32 (- _minuteDelta _minute))))
        (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_VALID_TIME_SECONDS) (Integer.jm_valueOf_1 (JR.i32 (- _secondDelta _second))))
        (set! _keySet (JR.send _hashMap jm_keySet_0))
        (set! _node (JR.send _document jm_createElement_1 (DownloadItemData.jstatic_NAME)))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _nameArray (JR.send _keySet jm_toArray_0))
        (set! _size (JR.length _nameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _name (vector-ref _nameArray _index))
            (set! _value (JR.send _hashMap jm_get_1 _name))
            (set! _value (JR.send _stringUtil jm_getNonNull_1 _value))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_view_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (DownloadableItemView.jclassValue) DownloadableItemView%)
(JR.registerType "DownloadableItemView" DownloadableItemView%)

(define (DownloadableItemView.jinit_1 this _downloadableItem)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_downloadableItem this _downloadableItem))))
(define (DownloadableItemView.jnew_1 _downloadableItem)
  (define this (new DownloadableItemView% [jclass "DownloadableItemView"]))
  (DownloadableItemView.jinit_1 this _downloadableItem)
  this)



