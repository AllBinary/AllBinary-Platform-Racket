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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim

(require racket/class racket/lazy-require
  "../../../../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AuthorizeNetSimData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim.AuthorizeNetSimData")))
(define (AuthorizeNetSimData.jclassValue) AuthorizeNetSimData%)
(JR.registerType "AuthorizeNetSimData" AuthorizeNetSimData%)

(define AuthorizeNetSimData.jcell_X_FP_HASH 'jnone)
(define (AuthorizeNetSimData.jstatic_X_FP_HASH)
  (when (eq? AuthorizeNetSimData.jcell_X_FP_HASH 'jnone) (set! AuthorizeNetSimData.jcell_X_FP_HASH "x_fp_hash"))
  AuthorizeNetSimData.jcell_X_FP_HASH)
(define (AuthorizeNetSimData.jsetstatic_X_FP_HASH value) (set! AuthorizeNetSimData.jcell_X_FP_HASH value))

(define AuthorizeNetSimData.jcell_X_FP_SEQUENCE 'jnone)
(define (AuthorizeNetSimData.jstatic_X_FP_SEQUENCE)
  (when (eq? AuthorizeNetSimData.jcell_X_FP_SEQUENCE 'jnone) (set! AuthorizeNetSimData.jcell_X_FP_SEQUENCE "x_fp_sequence"))
  AuthorizeNetSimData.jcell_X_FP_SEQUENCE)
(define (AuthorizeNetSimData.jsetstatic_X_FP_SEQUENCE value) (set! AuthorizeNetSimData.jcell_X_FP_SEQUENCE value))

(define AuthorizeNetSimData.jcell_X_FP_TIMESTAMP 'jnone)
(define (AuthorizeNetSimData.jstatic_X_FP_TIMESTAMP)
  (when (eq? AuthorizeNetSimData.jcell_X_FP_TIMESTAMP 'jnone) (set! AuthorizeNetSimData.jcell_X_FP_TIMESTAMP "x_fp_timestamp"))
  AuthorizeNetSimData.jcell_X_FP_TIMESTAMP)
(define (AuthorizeNetSimData.jsetstatic_X_FP_TIMESTAMP value) (set! AuthorizeNetSimData.jcell_X_FP_TIMESTAMP value))

(define AuthorizeNetSimData.jcell_X_SHOW_FORM 'jnone)
(define (AuthorizeNetSimData.jstatic_X_SHOW_FORM)
  (when (eq? AuthorizeNetSimData.jcell_X_SHOW_FORM 'jnone) (set! AuthorizeNetSimData.jcell_X_SHOW_FORM "x_show_form"))
  AuthorizeNetSimData.jcell_X_SHOW_FORM)
(define (AuthorizeNetSimData.jsetstatic_X_SHOW_FORM value) (set! AuthorizeNetSimData.jcell_X_SHOW_FORM value))

(define AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM 'jnone)
(define (AuthorizeNetSimData.jstatic_X_HEADER_HTML_PAYMENT_FORM)
  (when (eq? AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM 'jnone) (set! AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM "x_header_html_payment_form"))
  AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM)
(define (AuthorizeNetSimData.jsetstatic_X_HEADER_HTML_PAYMENT_FORM value) (set! AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM value))

(define AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM 'jnone)
(define (AuthorizeNetSimData.jstatic_X_FOOTER_HTML_PAYMENT_FORM)
  (when (eq? AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM 'jnone) (set! AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM "x_footer_html_payment_form"))
  AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM)
(define (AuthorizeNetSimData.jsetstatic_X_FOOTER_HTML_PAYMENT_FORM value) (set! AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM value))

(define AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT 'jnone)
(define (AuthorizeNetSimData.jstatic_X_HEADER_HTML_RECEIPT)
  (when (eq? AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT 'jnone) (set! AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT "x_header_html_receipt"))
  AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT)
(define (AuthorizeNetSimData.jsetstatic_X_HEADER_HTML_RECEIPT value) (set! AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT value))

(define AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT 'jnone)
(define (AuthorizeNetSimData.jstatic_X_FOOTER_HTML_RECEIPT)
  (when (eq? AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT 'jnone) (set! AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT "x_footer_html_receipt"))
  AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT)
(define (AuthorizeNetSimData.jsetstatic_X_FOOTER_HTML_RECEIPT value) (set! AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT value))

(define AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT 'jnone)
(define (AuthorizeNetSimData.jstatic_X_RECEIPT_LINK_TEXT)
  (when (eq? AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT 'jnone) (set! AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT "x_receipt_link_text"))
  AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT)
(define (AuthorizeNetSimData.jsetstatic_X_RECEIPT_LINK_TEXT value) (set! AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT value))

(define AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL 'jnone)
(define (AuthorizeNetSimData.jstatic_X_RECEIPT_LINK_URL)
  (when (eq? AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL 'jnone) (set! AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL "x_receipt_link_url"))
  AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL)
(define (AuthorizeNetSimData.jsetstatic_X_RECEIPT_LINK_URL value) (set! AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL value))

(define AuthorizeNetSimData.jcell_X_LOGO_URL 'jnone)
(define (AuthorizeNetSimData.jstatic_X_LOGO_URL)
  (when (eq? AuthorizeNetSimData.jcell_X_LOGO_URL 'jnone) (set! AuthorizeNetSimData.jcell_X_LOGO_URL "x_logo_url"))
  AuthorizeNetSimData.jcell_X_LOGO_URL)
(define (AuthorizeNetSimData.jsetstatic_X_LOGO_URL value) (set! AuthorizeNetSimData.jcell_X_LOGO_URL value))

(define AuthorizeNetSimData.jcell_X_BACKGROUND_URL 'jnone)
(define (AuthorizeNetSimData.jstatic_X_BACKGROUND_URL)
  (when (eq? AuthorizeNetSimData.jcell_X_BACKGROUND_URL 'jnone) (set! AuthorizeNetSimData.jcell_X_BACKGROUND_URL "x_background_url"))
  AuthorizeNetSimData.jcell_X_BACKGROUND_URL)
(define (AuthorizeNetSimData.jsetstatic_X_BACKGROUND_URL value) (set! AuthorizeNetSimData.jcell_X_BACKGROUND_URL value))

(define AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND 'jnone)
(define (AuthorizeNetSimData.jstatic_X_COLOR_BACKGROUND)
  (when (eq? AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND 'jnone) (set! AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND "x_color_background"))
  AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND)
(define (AuthorizeNetSimData.jsetstatic_X_COLOR_BACKGROUND value) (set! AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND value))

(define AuthorizeNetSimData.jcell_X_COLOR_LINK 'jnone)
(define (AuthorizeNetSimData.jstatic_X_COLOR_LINK)
  (when (eq? AuthorizeNetSimData.jcell_X_COLOR_LINK 'jnone) (set! AuthorizeNetSimData.jcell_X_COLOR_LINK "x_color_link"))
  AuthorizeNetSimData.jcell_X_COLOR_LINK)
(define (AuthorizeNetSimData.jsetstatic_X_COLOR_LINK value) (set! AuthorizeNetSimData.jcell_X_COLOR_LINK value))

(define AuthorizeNetSimData.jcell_X_COLOR_TEXT 'jnone)
(define (AuthorizeNetSimData.jstatic_X_COLOR_TEXT)
  (when (eq? AuthorizeNetSimData.jcell_X_COLOR_TEXT 'jnone) (set! AuthorizeNetSimData.jcell_X_COLOR_TEXT "x_color_text"))
  AuthorizeNetSimData.jcell_X_COLOR_TEXT)
(define (AuthorizeNetSimData.jsetstatic_X_COLOR_TEXT value) (set! AuthorizeNetSimData.jcell_X_COLOR_TEXT value))

(define AuthorizeNetSimData.jcell_X_RELAY_URL 'jnone)
(define (AuthorizeNetSimData.jstatic_X_RELAY_URL)
  (when (eq? AuthorizeNetSimData.jcell_X_RELAY_URL 'jnone) (set! AuthorizeNetSimData.jcell_X_RELAY_URL "x_relay_url"))
  AuthorizeNetSimData.jcell_X_RELAY_URL)
(define (AuthorizeNetSimData.jsetstatic_X_RELAY_URL value) (set! AuthorizeNetSimData.jcell_X_RELAY_URL value))

(define (AuthorizeNetSimData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AuthorizeNetSimData.jnew_0)
  (define this (new AuthorizeNetSimData% [jclass "AuthorizeNetSimData"]))
  (AuthorizeNetSimData.jinit_0 this)
  this)



