# Purchase Order Management & Reporting System

## Project Overview
The Purchase Order Management & Reporting System is an SAP ABAP project developed to retrieve, display, email, and preview Purchase Order details efficiently.

The application provides users with multiple options to manage and review Purchase Order information based on selected criteria.

## Technologies Used
- SAP S/4HANA
- SAP ABAP
- ABAP Dictionary (DDIC)
- Open SQL
- Object-Oriented ABAP
- OO ALV
- Smart Forms
- Function Modules
- CL_BCS (Email Functionality)

## Key Features

### 1. Purchase Order Report
- Selection screen with filters for PO Creation Date, Vendor, and Purchase Order Number.
- Fetches Purchase Order and related details from SAP tables.

### 2. ALV Report
- Displays Purchase Order information using OO ALV.
- Provides clickable Purchase Order numbers.
- Navigates to transaction ME23N to view Purchase Order details.

### 3. Email Functionality
- Sends Purchase Order report data through email.
- Provides an Excel attachment.
- Uses a custom Z-table to maintain email IDs based on Purchasing Organization and Purchasing Group.

### 4. Smart Form Preview
- Displays Purchase Order details in a formatted Smart Form.
- Includes vendor address information.

## SAP Tables Used
- EKKO – Purchase Order Header Data
- EKPO – Purchase Order Item Data
- LFA1 – Vendor Master Data
- MAKT – Material Descriptions
- T001W – Plant Information

## Project Objects
- Structure: ZST_PO_REPORT
- Table Type: ZIT_PO_REPORT
- Global Class: ZCL_PURCHASEORDER_REPORT
- Function Group: ZFG_PO_EMAIL
- Function Module: ZSEND_PO_EMAIL
- Custom Table: ZPO_MAIL2

## Learning Outcomes
- Practical experience with ABAP Dictionary and Open SQL.
- Implementation of Object-Oriented ABAP.
- Development of OO ALV reports and event handling.
- Email integration using CL_BCS.
- Smart Form development and preview functionality.

## Author
SAP ABAP Developer | B.Sc. IT Graduate

## Project Screenshots
### 1. Purchase Order Selection Screen
![Selection Screen](Screenshots/Selection%20screen.png)

### 2. OO ALV Report
![ALV Report](Screenshots/ALV%20report.png)

### 3. Smart Form Preview
![Smart Form Preview](Screenshots/SmartForm%20Preview.png)

### 4. Email Output
![Email Output](Screenshots/Excel%20attachement.png)

### 5. Hotswspot Functionality
![Hotspot Functinality](Screenshots/Hotspot%20functionality.png)
