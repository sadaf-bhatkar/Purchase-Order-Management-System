FUNCTION ZSEND_PO_EMAIL.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IT_EMAIL) TYPE  ZIT_EMAIL
*"     VALUE(IV_XLSX) TYPE  XSTRING
*"----------------------------------------------------------------------

DATA: lo_send_request TYPE REF TO cl_bcs,
        lo_document     TYPE REF TO cl_document_bcs,
        lo_recipient    TYPE REF TO if_recipient_bcs.

  DATA: lt_text TYPE soli_tab.
  DATA: ls_text TYPE soli.

  DATA: lt_binary TYPE solix_tab.
  DATA: lv_size TYPE so_obj_len.

  DATA: lv_email TYPE ad_smtpadr.

  DATA: lo_exception TYPE REF TO cx_bcs.


  TRY.

      "Create send request
      lo_send_request = cl_bcs=>create_persistent( ).


      "Create email body
      CLEAR ls_text.
      ls_text-line = 'Please find attached the Purchase Order Report.'.
      APPEND ls_text TO lt_text.

      CLEAR ls_text.
      ls_text-line = 'This is an automated email from SAP.'.
      APPEND ls_text TO lt_text.

      "Convert XSTRING to binary
      CALL FUNCTION 'SCMS_XSTRING_TO_BINARY'
        EXPORTING
          buffer     = iv_xlsx
        TABLES
          binary_tab = lt_binary.


      "Create email document
      lo_document = cl_document_bcs=>create_document(
        i_type    = 'RAW'
        i_subject = 'Purchase Order Report'
        i_text    = lt_text ).

      "Add XLSX attachment
      lv_size = xstrlen( iv_xlsx ).

      lo_document->add_attachment(
        i_attachment_type    = 'BIN'
        i_attachment_subject = 'PO_REPORT.XLSX'
        i_attachment_size   = lv_size
        i_att_content_hex   = lt_binary ).


      "Attach document to send request
      lo_send_request->set_document( lo_document ).


      "Create recipient

       LOOP AT it_email INTO lv_email.

        IF lv_email IS INITIAL.
          CONTINUE.
        ENDIF.

        lo_recipient =
          cl_cam_address_bcs=>create_internet_address(
            i_address_string = lv_email ).

        lo_send_request->add_recipient( lo_recipient ).

      ENDLOOP.


      "Send
      lo_send_request->send(
        i_with_error_screen = 'X' ).


      COMMIT WORK.

      MESSAGE 'Email(s) sent successfully' TYPE 'I'.


    CATCH cx_bcs INTO lo_exception.

      MESSAGE lo_exception->get_text( ) TYPE 'I'.

  ENDTRY.

ENDFUNCTION.