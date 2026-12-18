  method DISPLAY_REPORT.

  DATA gr_alv TYPE REF TO cl_salv_table.


  DATA lo_columns TYPE REF TO cl_salv_columns_table.
  DATA lo_column TYPE REF TO cl_salv_column_table.
  DATA lo_events TYPE REF TO cl_salv_events_table.

TRY.
*    creating ALV
    CALL METHOD cl_salv_table=>factory
      IMPORTING
        r_salv_table = gr_alv
      CHANGING
        t_table      = it_po.

    gt_po = it_po.

    CALL METHOD gr_alv->get_event
      RECEIVING
        value = lo_events.

    SET HANDLER me->handle_link_click FOR lo_events.

*    get columns
    CALL METHOD gr_alv->get_columns
      RECEIVING
        value = lo_columns.

*    get ebeln column
    TRY.

          lo_column ?= lo_columns->get_column( 'EBELN' ).

          CALL METHOD lo_column->set_cell_type
            EXPORTING
              value = if_salv_c_cell_type=>hotspot.

        CATCH cx_salv_not_found.

          MESSAGE 'EBELN column not found' TYPE 'I'.

        CATCH cx_salv_data_error.

          MESSAGE 'Error while setting hotspot' TYPE 'I'.

      ENDTRY.

*    display ALV
    CALL METHOD gr_alv->display( ).

  CATCH cx_salv_msg.

    MESSAGE 'Error while displaying ALV' TYPE 'I'.

  CATCH cx_salv_not_found.

    MESSAGE 'ebeln column not found' TYPE 'I'.

ENDTRY.

  endmethod.