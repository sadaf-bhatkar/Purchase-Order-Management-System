*&---------------------------------------------------------------------*
*& Report ZPURCHASEORDER_REPORT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPURCHASEORDER_REPORT.

DATA v_aedat TYPE ekko-aedat.
DATA v_lifnr TYPE ekko-lifnr.
DATA v_ebeln TYPE ekko-ebeln.

SELECT-OPTIONS:
  s_aedat FOR v_aedat,
  s_lifnr FOR v_lifnr,
  s_ebeln FOR v_ebeln.

PARAMETERS:
  p_disp RADIOBUTTON GROUP r1 DEFAULT 'X',
  p_mail RADIOBUTTON GROUP r1,
  p_prev RADIOBUTTON GROUP r1.

DATA: wa_po TYPE zst_po_report.
DATA: it_po TYPE zit_po_report.

DATA lo_po_report TYPE REF TO zcl_purchaseorder_report.

SELECT
 ekko~ebeln,
 ekpo~ebelp,
 ekko~bukrs,
 ekko~aedat,
 ekko~ernam,
 ekko~lifnr,
 lfa1~name1,
 ekko~ekorg,
 ekko~ekgrp,
 ekpo~matnr,
 makt~maktx,
 ekpo~werks,
 t001w~name1,
 ekpo~meins,
 ekpo~netwr,
 ekpo~peinh,
 ekpo~menge,
 ekko~waers
 INTO TABLE @it_po
  FROM ekko
  INNER JOIN ekpo
    ON ekko~ebeln = ekpo~ebeln
  INNER JOIN lfa1
    ON ekko~lifnr = lfa1~lifnr
  LEFT OUTER JOIN makt
    ON ekpo~matnr = makt~matnr
    AND makt~spras = @sy-langu
  INNER JOIN t001w
    ON ekpo~werks = t001w~werks
  WHERE ekko~aedat IN @s_aedat
    AND ekko~lifnr IN @s_lifnr
    AND ekko~ebeln IN @s_ebeln.


IF sy-subrc <> 0.
  MESSAGE 'No purchase orders found' TYPE 'I'.
  EXIT.
ENDIF.

*CALL METHOD zcl_purchaseorder_report=>display_report
*    CHANGING
*      it_po = it_po.


CREATE OBJECT lo_po_report.

IF p_disp = 'X'.

  lo_po_report->display_report(
   CHANGING
      it_po = it_po ).

ELSEIF p_mail = 'X'.

  lo_po_report->send_email(
    EXPORTING
      it_po = it_po ).

ELSEIF p_prev = 'X'.

  lo_po_report->preview(
    EXPORTING
      it_po = it_po ).
ENDIF.