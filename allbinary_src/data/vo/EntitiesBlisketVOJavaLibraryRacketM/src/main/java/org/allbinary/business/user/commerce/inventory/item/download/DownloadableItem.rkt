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
  "../../../../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/generator/ProductIdGenerator.rkt" (ProductIdGenerator.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/time/TimeUtil.rkt" (TimeUtil.jm_getInstance_0)])
(lazy-require ["./DownloadItemData.rkt" (DownloadItemData.jstatic_VALID_TIME_YEARS DownloadItemData.jstatic_VALID_TIME_MONTHS DownloadItemData.jstatic_VALID_TIME_DAYS DownloadItemData.jstatic_VALID_TIME_HOURS DownloadItemData.jstatic_VALID_TIME_MINUTES DownloadItemData.jstatic_VALID_TIME_SECONDS DownloadItemData.jstatic_ID DownloadItemData.jstatic_SYSTEM DownloadItemData.jstatic_PLATFORM DownloadItemData.jstatic_SPECIAL_NAME DownloadItemData.jstatic_VERSION DownloadItemData.jstatic_CHANGES DownloadItemData.jstatic_LICENSE_FILE DownloadItemData.jstatic_FILE DownloadItemData.jstatic_SIZE DownloadItemData.jstatic_VALID_TIME DownloadItemData.jstatic_RETRIES)])
(provide (all-defined-out))

(define DownloadableItem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem")
    (field [f_id JR.null])
    (field [f_basicItemId JR.null])
    (field [f_enabled JR.null])
    (field [f_system JR.null])
    (field [f_platform JR.null])
    (field [f_specialName JR.null])
    (field [f_version JR.null])
    (field [f_changes JR.null])
    (field [f_licenseFile JR.null])
    (field [f_file JR.null])
    (field [f_size JR.null])
    (field [f_validTime JR.null])
    (field [f_retries JR.null])
    (define/public (jm_toVector_0)
    (let ([_calendar JR.null][_time JR.null][_values JR.null])
      (let/ec jreturn
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.str (JR.send _calendar jm_getTimeInMillis_0)))
        (set! _values (BasicArrayListD.jnew_0))
        (JR.send _values jm_add_1 (JR.send this jm_getId_0))
        (JR.send _values jm_add_1 (JR.get-field f_basicItemId this))
        (JR.send _values jm_add_1 (JR.get-field f_enabled this))
        (JR.send _values jm_add_1 (JR.send this jm_getSpecialName_0))
        (JR.send _values jm_add_1 (JR.send this jm_getVersion_0))
        (JR.send _values jm_add_1 (JR.send this jm_getChanges_0))
        (JR.send _values jm_add_1 (JR.send this jm_getSystem_0))
        (JR.send _values jm_add_1 (JR.send this jm_getPlatform_0))
        (JR.send _values jm_add_1 (JR.send this jm_getLicenseFile_0))
        (JR.send _values jm_add_1 (JR.send this jm_getFile_0))
        (JR.send _values jm_add_1 (JR.str (JR.send this jm_getSize_0)))
        (JR.send _values jm_add_1 (JR.str (JR.send this jm_getValidTime_0)))
        (JR.send _values jm_add_1 (JR.send this jm_getRetries_0))
        (JR.send _values jm_add_1 _time)
        (JR.send _values jm_add_1 _time)
        (jreturn _values))))
    (define/public (jm_toHashMap_0)
    (let ([_values JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _values (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_ID) (JR.send this jm_getId_0))
        (JR.send _values jm_put_2 (JR.get-field f_ID (BasicItemData.jm_getInstance_0)) (JR.get-field f_basicItemId this))
        (JR.send _values jm_put_2 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0)) (JR.get-field f_enabled this))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_SYSTEM) (JR.send this jm_getSystem_0))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_PLATFORM) (JR.send this jm_getPlatform_0))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_SPECIAL_NAME) (JR.send this jm_getSpecialName_0))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_VERSION) (JR.send this jm_getVersion_0))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_CHANGES) (JR.send this jm_getChanges_0))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_LICENSE_FILE) (JR.send this jm_getLicenseFile_0))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_FILE) (JR.send this jm_getFile_0))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_SIZE) (JR.str (JR.send this jm_getSize_0)))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_VALID_TIME) (JR.str (JR.send this jm_getValidTime_0)))
        (JR.send _values jm_put_2 (DownloadItemData.jstatic_RETRIES) (JR.send this jm_getRetries_0))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _values jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _time)
        (jreturn _values))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))
    (define/public (jm_getSystem_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_system this)))))
    (define/public (jm_getPlatform_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_platform this)))))
    (define/public (jm_getSpecialName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_specialName this)))))
    (define/public (jm_getVersion_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_version this)))))
    (define/public (jm_getChanges_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_changes this)))))
    (define/public (jm_getLicenseFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_licenseFile this)))))
    (define/public (jm_getFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_file this)))))
    (define/public (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_size this)))))
    (define/public (jm_getValidTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_validTime this)))))
    (define/public (jm_getRetries_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_retries this)))))))
(define (DownloadableItem.jclassValue) DownloadableItem%)
(JR.registerType "DownloadableItem" DownloadableItem%)

(define (DownloadableItem.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_id)
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_EMPTY_STRING JR.null])
      (let/ec jreturn
        (set! _EMPTY_STRING (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (JR.set-field! f_id this (JR.send (ProductIdGenerator.jnew_0) jm_getNext_0))
        (JR.set-field! f_basicItemId this _id)
        (JR.set-field! f_enabled this (JR.get-field f_YES (EntryData.jm_getInstance_0)))
        (JR.set-field! f_system this "Java")
        (JR.set-field! f_platform this "Android")
        (JR.set-field! f_specialName this _EMPTY_STRING)
        (JR.set-field! f_version this _EMPTY_STRING)
        (JR.set-field! f_changes this _EMPTY_STRING)
        (JR.set-field! f_licenseFile this _EMPTY_STRING)
        (JR.set-field! f_file this _EMPTY_STRING)
        (JR.set-field! f_size this (Long.jm_valueOf_1 0))
        (JR.set-field! f_validTime this (Long.jm_valueOf_1 0))
        (JR.set-field! f_retries this _EMPTY_STRING)))) jp1)]
        [else
         ((lambda (_hashMap)
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_value JR.null][_validTime JR.null][_totalYears JR.null][_totalMonths JR.null][_totalDays JR.null][_totalHours JR.null][_totalMinutes JR.null][_totalSeconds JR.null][_totalTime JR.null])
      (let/ec jreturn
        (JR.set-field! f_id this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_ID)))
        (JR.set-field! f_basicItemId this (JR.send _hashMap jm_get_1 (JR.get-field f_ID (BasicItemData.jm_getInstance_0))))
        (JR.set-field! f_enabled this (JR.send _hashMap jm_get_1 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0))))
        (JR.set-field! f_system this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_SYSTEM)))
        (JR.set-field! f_platform this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_PLATFORM)))
        (JR.set-field! f_specialName this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_SPECIAL_NAME)))
        (JR.set-field! f_version this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_VERSION)))
        (JR.set-field! f_changes this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_CHANGES)))
        (JR.set-field! f_licenseFile this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_LICENSE_FILE)))
        (JR.set-field! f_file this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_FILE)))
        (set! _value (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_SIZE)))
        (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _value))
            (begin
            (JR.set-field! f_size this (Long.jm_valueOf_1 _value)))
            (begin
            (JR.set-field! f_size this 0)))
        (set! _validTime (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_VALID_TIME)))
        (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _validTime))
            (begin
            (JR.set-field! f_validTime this (Long.jm_valueOf_1 _validTime)))
            (begin
            (set! _totalYears (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_VALID_TIME_YEARS)))
            (set! _totalMonths (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_VALID_TIME_MONTHS)))
            (set! _totalDays (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_VALID_TIME_DAYS)))
            (set! _totalHours (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_VALID_TIME_HOURS)))
            (set! _totalMinutes (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_VALID_TIME_MINUTES)))
            (set! _totalSeconds (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_VALID_TIME_SECONDS)))
            (set! _totalTime (JR.send (TimeUtil.jm_getInstance_0) jm_getTotalTime_6 _totalYears _totalMonths _totalDays _totalHours _totalMinutes _totalSeconds))
            (JR.set-field! f_validTime this _totalTime)))
        (JR.set-field! f_retries this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_RETRIES)))))) jp1)]))

(define (DownloadableItem.jnew_1 jp1)
  (define this (new DownloadableItem% [jclass "DownloadableItem"]))
  (DownloadableItem.jinit_1 this jp1)
  this)



